package base.api.feature.organizer.service;

import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.organizer.dto.request.SaveOrganizerDraftRequest;
import base.api.feature.organizer.dto.request.SubmitOrganizerApplicationRequest;
import base.api.feature.organizer.dto.response.OrganizerApplicationDetailsResponse;
import base.api.feature.organizer.dto.response.OrganizerApplicationResponse;
import base.api.feature.organizer.repository.IOrganizerDocumentRepository;
import base.api.feature.organizer.repository.IOrganizerProfileRepository;
import base.api.shared.entity.organizer.OrganizerDocumentModel;
import base.api.shared.entity.organizer.OrganizerProfileModel;
import base.api.shared.enums.OrganizerDocumentType;
import base.api.shared.enums.BusinessType;
import base.api.shared.enums.OrganizerDocumentStatus;
import base.api.shared.enums.OrganizerProfileStatus;
import base.api.shared.enums.UserRole;
import base.api.shared.exception.ConflictException;
import base.api.shared.exception.ForbiddenException;
import base.api.shared.exception.UnauthorizedException;
import base.api.shared.exception.NotFoundException;
import base.api.shared.entity.UserModel;
import jakarta.validation.Validator;
import jakarta.validation.groups.Default;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.support.TransactionSynchronization;
import org.springframework.transaction.support.TransactionSynchronizationManager;
import org.springframework.web.multipart.MultipartFile;

import java.time.LocalDateTime;
import java.time.Clock;
import java.util.LinkedHashMap;

@Slf4j
@Service
@RequiredArgsConstructor
public class OrganizerApplicationService {
    private static final String RESERVED_TAX_ID = "This tax ID belongs to an approved or contract-pending Organizer";
    static final java.util.List<OrganizerProfileStatus> TAX_ID_RESERVING_STATUSES = java.util.List.of(
            OrganizerProfileStatus.APPROVED, OrganizerProfileStatus.CONTRACT_PENDING);
    private final IUserRepository users;
    private final IOrganizerProfileRepository profiles;
    private final IOrganizerDocumentRepository documents;
    private final PrivateOrganizerDocumentStorage storage;
    private final Clock organizerApplicationClock;
    private final Validator validator;

    @Transactional(readOnly = true)
    public OrganizerApplicationDetailsResponse current(Long actorId) {
        requireEligible(users.findById(actorId)
                .orElseThrow(() -> new UnauthorizedException("Account not found")));
        return OrganizerApplicationDetailsResponse.from(owned(actorId, false));
    }

    /** Explicit, idempotent creation; GET requests never create profiles. */
    @Transactional
    public OrganizerApplicationDetailsResponse startDraft(Long actorId) {
        var user = lockEligibleUser(actorId);
        var existing = profiles.findByOrganizerIdForUpdate(actorId);
        if (existing.isPresent()) {
            requireOwner(actorId, existing.get());
            if (existing.get().getStatus() != OrganizerProfileStatus.REJECTED) {
                requireDraft(existing.get());
                return OrganizerApplicationDetailsResponse.from(existing.get());
            }
            if (user.getRole() != UserRole.USER) throw new ForbiddenException("Only an applicant can reapply");
        }
        var profile = new OrganizerProfileModel();
        profile.setOrganizer(user);
        profiles.saveAndFlush(profile);
        return OrganizerApplicationDetailsResponse.from(profile);
    }

    @Transactional(readOnly = true)
    public java.util.List<OrganizerApplicationDetailsResponse> history(Long actorId) {
        requireEligible(users.findById(actorId)
                .orElseThrow(() -> new UnauthorizedException("Account not found")));
        return profiles.findByOrganizerIdAndStatusOrderByIdDesc(actorId, OrganizerProfileStatus.REJECTED)
                .stream().map(OrganizerApplicationDetailsResponse::from).toList();
    }

    @Transactional
    public OrganizerApplicationDetailsResponse saveDraft(Long actorId, SaveOrganizerDraftRequest request) {
        lockEligibleUser(actorId);
        var profile = owned(actorId, true);
        requireDraft(profile);
        validate(request);
        if (request.businessType() == BusinessType.OTHER && profile.getBusinessType() != BusinessType.OTHER) {
            throw new OrganizerApplicationValidationException(java.util.Map.of("businessType", "Choose a supported business type"));
        }
        if (hasReservedTaxId(request.taxId())) {
            throw new OrganizerApplicationValidationException(java.util.Map.of("taxId", RESERVED_TAX_ID));
        }
        if (request.representativeName() != null) {
            OrganizerRepresentativeIdentity.validate(request.representativeName(),
                    documents.findByOrganizerProfileIdAndCurrentTrueOrderByIdDesc(profile.getId()), storage);
        }
        apply(profile, new SubmitOrganizerApplicationRequest(request.legalName(), request.businessType(),
                request.taxId(), request.representativeName(), request.address(), request.contactPhone(), request.contactEmail(), request.registrationReason()));
        profiles.saveAndFlush(profile);
        return OrganizerApplicationDetailsResponse.from(profile);
    }

    /** Final submission reads persisted fields and the current document under the profile lock. */
    @Transactional
    public OrganizerApplicationResponse submitDraft(Long actorId) {
        lockEligibleUser(actorId);
        var profile = owned(actorId, true);
        requireDraft(profile);
        var request = new SubmitOrganizerApplicationRequest(profile.getLegalName(), profile.getBusinessType(),
                profile.getTaxId(), profile.getRepresentativeName(), profile.getAddress(), profile.getContactPhone(), profile.getContactEmail(), profile.getRegistrationReason());
        var errors = validationErrors(request, Default.class, SubmitOrganizerApplicationRequest.Submission.class);
        validateSubmissionType(request, errors);
        errors.putAll(OrganizerDocumentRequirements.errors(profile.getBusinessType(),
                documents.findByOrganizerProfileIdAndCurrentTrueOrderByIdDesc(profile.getId()), false));
        if (!errors.isEmpty()) throw new OrganizerApplicationValidationException(errors);
        requireAvailableTaxId(request.taxId());
        OrganizerRepresentativeIdentity.validate(request.representativeName(),
                documents.findByOrganizerProfileIdAndCurrentTrueOrderByIdDesc(profile.getId()), storage);
        apply(profile, request);
        return markSubmitted(profile);
    }

    /** Preserve the original multipart contract and allow a draft's existing license to be reused. */
    @Transactional
    public OrganizerApplicationResponse submit(Long actorId, SubmitOrganizerApplicationRequest request, MultipartFile file) {
        var user = lockEligibleUser(actorId);
        var errors = validationErrors(request, Default.class, SubmitOrganizerApplicationRequest.Submission.class);
        validateSubmissionType(request, errors);
        if (!errors.isEmpty()) throw new OrganizerApplicationValidationException(errors);
        var existing = profiles.findByOrganizerIdForUpdate(actorId);
        var profile = existing.orElseGet(OrganizerProfileModel::new);
        if (existing.isPresent()) {
            requireOwner(actorId, profile);
            requireDraft(profile);
        }
        requireAvailableTaxId(request.taxId());
        var currentLicense = existing.isEmpty() ? java.util.Optional.<OrganizerDocumentModel>empty()
                : documents.findFirstByOrganizerProfileIdAndDocumentTypeAndCurrentTrueOrderByIdDesc(
                        profile.getId(), OrganizerDocumentType.BUSINESS_LICENSE);
        if (currentLicense.isPresent() && file != null) {
            throw new ConflictException("A current business license already exists. Submit without uploading it again");
        }
        if (currentLicense.isPresent() && (currentLicense.get().getStatus() == OrganizerDocumentStatus.REJECTED
                || currentLicense.get().getFileUrl() == null || currentLicense.get().getFileUrl().isBlank())) {
            throw new OrganizerApplicationValidationException(java.util.Map.of("businessLicense", "A valid current business license is required"));
        }
        if (currentLicense.isEmpty() && file == null) {
            throw new OrganizerApplicationValidationException(java.util.Map.of("businessLicense", "A business license is required"));
        }
        var currentDocuments = existing.isPresent()
                ? documents.findByOrganizerProfileIdAndCurrentTrueOrderByIdDesc(profile.getId()) : java.util.List.<OrganizerDocumentModel>of();
        var documentErrors = OrganizerDocumentRequirements.errors(request.businessType(), currentDocuments, file != null);
        if (!documentErrors.isEmpty()) throw new OrganizerApplicationValidationException(documentErrors);
        OrganizerRepresentativeIdentity.validate(request.representativeName(), currentDocuments, storage);
        profile.setOrganizer(user);
        apply(profile, request);
        var receipt = markSubmitted(profile);
        var stored = currentLicense.isEmpty() ? storage.store(file, profile.getId()) : null;
        if (stored != null) registerRollbackCleanup(stored);
        if (stored != null) {
            var document = new OrganizerDocumentModel();
            document.setOrganizerProfile(profile);
            document.setDocumentType(OrganizerDocumentType.BUSINESS_LICENSE);
            document.setFileName(stored.originalName());
            document.setFileUrl(stored.key());
            documents.saveAndFlush(document);
        }
        return receipt;
    }

    public record RepresentativeNameCheck(boolean valid, String message) {}

    /** A read-only comparison from the caller's perspective; legacy OCR metadata is cached under the profile lock. */
    @Transactional
    public RepresentativeNameCheck checkRepresentativeName(Long actorId, Long applicationId, String name) {
        lockEligibleUser(actorId);
        var profile = owned(actorId, true);
        requireDraft(profile);
        if (!profile.getId().equals(applicationId))
            throw new ConflictException("The current application changed. Reload before checking the representative name");
        try {
            OrganizerRepresentativeIdentity.validate(name,
                    documents.findByOrganizerProfileIdAndCurrentTrueOrderByIdDesc(profile.getId()), storage);
            return new RepresentativeNameCheck(true, null);
        } catch (OrganizerApplicationValidationException mismatch) {
            return new RepresentativeNameCheck(false, mismatch.getErrors().get("representativeName"));
        }
    }

    private void registerRollbackCleanup(PrivateOrganizerDocumentStorage.StoredDocument stored) {
        TransactionSynchronizationManager.registerSynchronization(new TransactionSynchronization() {
            @Override
            public void afterCompletion(int status) {
                if (status == STATUS_ROLLED_BACK) {
                    try {
                        storage.delete(stored);
                    } catch (RuntimeException ex) {
                        log.error("Could not clean up document after application rollback");
                    }
                }
            }
        });
    }

    private void apply(OrganizerProfileModel profile, SubmitOrganizerApplicationRequest request) {
        profile.setLegalName(request.legalName());
        profile.setBusinessType(request.businessType());
        profile.setTaxId(request.taxId());
        profile.setRepresentativeName(request.representativeName());
        profile.setAddress(request.address());
        profile.setContactPhone(request.contactPhone());
        profile.setContactEmail(request.contactEmail());
        profile.setRegistrationReason(request.registrationReason());
    }

    private OrganizerApplicationResponse markSubmitted(OrganizerProfileModel profile) {
        profile.setStatus(OrganizerProfileStatus.PENDING_REVIEW);
        profile.setSubmittedAt(LocalDateTime.now(organizerApplicationClock));
        profiles.saveAndFlush(profile);
        return new OrganizerApplicationResponse(profile.getId(), profile.getStatus(), profile.getSubmittedAt());
    }

    private UserModel lockEligibleUser(Long actorId) {
        var user = users.findByIdForApplication(actorId)
                .orElseThrow(() -> new UnauthorizedException("Account not found"));
        requireEligible(user);
        return user;
    }

    private void requireEligible(UserModel user) {
        if (!user.isActive() || !user.isVerified()
                || (user.getRole() != UserRole.USER && user.getRole() != UserRole.ORGANIZER)) {
            throw new ForbiddenException("An active, email-verified Customer or Organizer account is required");
        }
    }

    private OrganizerProfileModel owned(Long actorId, boolean lock) {
        var profile = (lock ? profiles.findByOrganizerIdForUpdate(actorId) : profiles.findByOrganizerId(actorId))
                .orElseThrow(() -> new NotFoundException("Organizer profile not found"));
        requireOwner(actorId, profile);
        return profile;
    }

    private void requireOwner(Long actorId, OrganizerProfileModel profile) {
        if (!actorId.equals(profile.getOrganizer().getId())) throw new ForbiddenException("This organizer profile belongs to another account");
    }

    private void requireDraft(OrganizerProfileModel profile) {
        if (profile.getStatus() != OrganizerProfileStatus.DRAFT) {
            throw new ConflictException("Only a DRAFT application can be saved or submitted through this flow");
        }
    }

    private void requireAvailableTaxId(String taxId) {
        if (hasReservedTaxId(taxId)) {
            throw new ConflictException(RESERVED_TAX_ID);
        }
    }

    private boolean hasReservedTaxId(String taxId) {
        return taxId != null && !taxId.isBlank()
                && profiles.existsByTaxIdAndStatusIn(taxId, TAX_ID_RESERVING_STATUSES);
    }

    private void validateSubmissionType(SubmitOrganizerApplicationRequest request, java.util.Map<String, String> errors) {
        var type = request.businessType();
        if (type == BusinessType.OTHER) {
            errors.put("businessType", "Choose a supported business type");
        } else if (type != null && request.taxId() != null && !request.taxId().isBlank()) {
            boolean household = type == BusinessType.HOUSEHOLD_BUSINESS;
            if (!request.taxId().matches(household ? "[0-9]{12}" : "[0-9]{10}")) {
                errors.put("taxId", household
                        ? "Enter the representative's 12-digit personal identification number"
                        : "Enter the 10-digit business tax ID");
            }
        }
    }

    private LinkedHashMap<String, String> validationErrors(Object request, Class<?>... groups) {
        var errors = new LinkedHashMap<String, String>();
        validator.validate(request, groups).forEach(violation -> errors.putIfAbsent(violation.getPropertyPath().toString(), violation.getMessage()));
        return errors;
    }

    private void validate(Object request) {
        var errors = validationErrors(request);
        if (!errors.isEmpty()) throw new OrganizerApplicationValidationException(errors);
    }
}
