package base.api.feature.organizer.service;

import base.api.feature.auth.repository.IUserRepository;
import base.api.feature.organizer.dto.request.SaveOrganizerDraftRequest;
import base.api.feature.organizer.repository.IOrganizerDocumentRepository;
import base.api.feature.organizer.repository.IOrganizerProfileRepository;
import base.api.shared.entity.RoleModel;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.organizer.OrganizerDocumentModel;
import base.api.shared.entity.organizer.OrganizerProfileModel;
import base.api.shared.enums.*;
import base.api.shared.exception.ForbiddenException;
import jakarta.validation.Validation;
import java.time.Clock;
import java.util.List;
import java.util.Optional;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import static org.assertj.core.api.Assertions.*;
import static org.mockito.Mockito.*;

class OrganizerRepresentativeIdentityServiceTest {
    private final IUserRepository users = mock(IUserRepository.class);
    private final IOrganizerProfileRepository profiles = mock(IOrganizerProfileRepository.class);
    private final IOrganizerDocumentRepository documents = mock(IOrganizerDocumentRepository.class);
    private final PrivateOrganizerDocumentStorage storage = mock(PrivateOrganizerDocumentStorage.class);
    private final OrganizerApplicationService service = new OrganizerApplicationService(users, profiles, documents,
            storage, Clock.systemUTC(), Validation.buildDefaultValidatorFactory().getValidator());
    private OrganizerProfileModel profile;
    private OrganizerDocumentModel front;

    @BeforeEach void setup() {
        var owner = new UserModel(); owner.setId(7L); owner.setVerified(true); owner.setStatus(UserStatus.ACTIVE);
        owner.setRoleEntity(new RoleModel("USER", null));
        when(users.findByIdForApplication(7L)).thenReturn(Optional.of(owner));
        profile = new OrganizerProfileModel(); profile.setId(42L); profile.setOrganizer(owner);
        profile.setStatus(OrganizerProfileStatus.DRAFT); profile.setBusinessType(BusinessType.HOUSEHOLD_BUSINESS);
        profile.setLegalName("Test household"); profile.setTaxId("012345678901");
        profile.setRepresentativeName("Nguyễn Văn An"); profile.setAddress("12 Test Street");
        profile.setContactEmail("owner@example.test"); profile.setContactPhone("0900000123");
        profile.setRegistrationReason("Offer working spaces");
        when(profiles.findByOrganizerIdForUpdate(7L)).thenReturn(Optional.of(profile));
        front = new OrganizerDocumentModel(); front.setDocumentType(OrganizerDocumentType.ID_CARD_FRONT);
        front.setFileUrl("front-private"); front.setIdentityHolderName("NGUYỄN VĂN AN");
        var back = new OrganizerDocumentModel(); back.setDocumentType(OrganizerDocumentType.ID_CARD_BACK); back.setFileUrl("back-private");
        back.setIdentityHolderName("NGUYEN VAN AN");
        var license = new OrganizerDocumentModel(); license.setDocumentType(OrganizerDocumentType.BUSINESS_LICENSE); license.setFileUrl("license-private");
        when(documents.findByOrganizerProfileIdAndCurrentTrueOrderByIdDesc(42L)).thenReturn(List.of(license, front, back));
    }

    private SaveOrganizerDraftRequest draft(String name) {
        return new SaveOrganizerDraftRequest(profile.getLegalName(), profile.getBusinessType(), profile.getTaxId(),
                name, profile.getAddress(), profile.getContactPhone(), profile.getContactEmail(), profile.getRegistrationReason());
    }

    @Test void editingTheNameAfterTheCardRejectsMismatchWithoutChangingTheSavedName() {
        assertThatThrownBy(() -> service.saveDraft(7L, draft("Nguyễn Văn Anh")))
                .isInstanceOf(OrganizerApplicationValidationException.class);
        assertThat(profile.getRepresentativeName()).isEqualTo("Nguyễn Văn An");
        verify(profiles, never()).saveAndFlush(any());
        service.saveDraft(7L, draft("NGUYỄN VĂN AN"));
        assertThat(profile.getRepresentativeName()).isEqualTo("NGUYỄN VĂN AN");
    }

    @Test void finalSubmissionCannotBypassTheNameGuardWithAnOlderSavedDraft() {
        profile.setRepresentativeName("Trần Văn Bình");
        assertThatThrownBy(() -> service.submitDraft(7L)).isInstanceOf(OrganizerApplicationValidationException.class);
        assertThat(profile.getStatus()).isEqualTo(OrganizerProfileStatus.DRAFT);
        verify(profiles, never()).saveAndFlush(any());
    }

    @Test void checkingALegacyCardCachesOnlyTheOcrNameAndDoesNotOverwriteTheApplicantName() {
        front.setIdentityHolderName(null);
        when(storage.readIdentityHolderName("front-private")).thenReturn("NGUYỄN VĂN AN");
        var rejected = service.checkRepresentativeName(7L, 42L, "Trần Văn Bình");
        assertThat(rejected.valid()).isFalse();
        assertThat(rejected.message()).isEqualTo(OrganizerIdentityName.MISMATCH);
        assertThat(service.checkRepresentativeName(7L, 42L, "Nguyễn Văn An").valid()).isTrue();
        assertThat(profile.getRepresentativeName()).isEqualTo("Nguyễn Văn An");
        verify(storage, times(1)).readIdentityHolderName("front-private");
    }

    @Test void diacriticVariantsReuseTheRecognizedNameWithoutOcrOrChangingTheApplicantName() {
        front.setIdentityHolderName("NGUYỄN VĂN AN");

        assertThat(service.checkRepresentativeName(7L, 42L, "nguyễn VĂN An").valid()).isTrue();
        assertThat(service.checkRepresentativeName(7L, 42L, "Nguyen Văn An").valid()).isTrue();
        assertThat(front.getIdentityHolderName()).isEqualTo("NGUYỄN VĂN AN");
        assertThat(profile.getRepresentativeName()).isEqualTo("Nguyễn Văn An");
        service.saveDraft(7L, draft("Nguyen Văn An"));
        assertThat(profile.getRepresentativeName()).isEqualTo("Nguyen Văn An");
        verifyNoInteractions(storage);
    }

    @Test void anotherAccountCannotCheckThisProfilesCard() {
        var other = new UserModel(); other.setId(99L); profile.setOrganizer(other);
        assertThatThrownBy(() -> service.checkRepresentativeName(7L, 42L, "Nguyễn Văn An"))
                .isInstanceOf(ForbiddenException.class);
        verifyNoInteractions(storage);
    }

    @Test void anIncorrectAccentFailsDuringNameEditingAndSavingThenRecoversWhenCorrected() {
        front.setIdentityHolderName("NGUYỄN HUY VŨ");
        when(storage.readIdentityHolderName("front-private")).thenReturn("NGUYỄN HUY VŨ");
        when(documents.findByOrganizerProfileIdAndCurrentTrueOrderByIdDesc(42L)).thenReturn(List.of(front));
        for (String wrong : List.of("Nguyễn Huy Vủ", "Nguyển Huy Vũ", "Nguyễn Húy Vũ")) {
            assertThat(service.checkRepresentativeName(7L, 42L, wrong).valid()).isFalse();
            assertThatThrownBy(() -> service.saveDraft(7L, draft(wrong)))
                    .isInstanceOf(OrganizerApplicationValidationException.class);
            assertThat(service.checkRepresentativeName(7L, 42L, "Nguyễn Huy Vũ").valid()).isTrue();
            assertThat(service.checkRepresentativeName(7L, 42L, "Nguyen Huy Vu").valid()).isTrue();
        }
    }

    @Test void staleOcrAccentsAreRefreshedFromTheCardRatherThanFromTheEnteredName() {
        front.setIdentityHolderName("NGUYÊN VĂN AN");
        when(storage.readIdentityHolderName("front-private")).thenReturn("NGUYỄN VĂN AN");
        assertThat(service.checkRepresentativeName(7L, 42L, "Nguyễn Văn An").valid()).isTrue();
        assertThat(front.getIdentityHolderName()).isEqualTo("NGUYỄN VĂN AN");
    }

    @Test void aStoredBackAloneRevalidatesWhenTheEnteredNameChangesInEitherDirection() {
        var back = new OrganizerDocumentModel(); back.setDocumentType(OrganizerDocumentType.ID_CARD_BACK);
        back.setFileUrl("back-private"); back.setIdentityHolderName("MAI DANG HUY");
        when(documents.findByOrganizerProfileIdAndCurrentTrueOrderByIdDesc(42L)).thenReturn(List.of(back));
        assertThat(service.checkRepresentativeName(7L, 42L, "Phan Trần Anh Thư").valid()).isFalse();
        assertThat(service.checkRepresentativeName(7L, 42L, "Mai Dang Huy").valid()).isTrue();
        assertThat(service.checkRepresentativeName(7L, 42L, "Mai Đăng Huy").message())
                .isEqualTo(OrganizerIdentityName.ACCENT_EVIDENCE_REQUIRED);
        assertThat(service.checkRepresentativeName(7L, 42L, "Mai Đăng Huy Anh").valid()).isFalse();
        assertThatThrownBy(() -> service.saveDraft(7L, draft("Phan Trần Anh Thư")))
                .isInstanceOf(OrganizerApplicationValidationException.class);
        assertThat(profile.getRepresentativeName()).isEqualTo("Nguyễn Văn An");
    }

    @Test void aBackOnlyUploadCannotBypassTheSavedRepresentativeName() {
        when(users.findById(7L)).thenReturn(Optional.of(profile.getOrganizer()));
        when(storage.inspectIdentityPhoto(any(), eq(OrganizerDocumentType.ID_CARD_BACK), isNull()))
                .thenReturn("MAI DANG HUY");
        var uploads = new OrganizerVerificationDocumentService(users, profiles, documents, storage);
        var file = new org.springframework.mock.web.MockMultipartFile("file", "back.png", "image/png", new byte[] {1});
        assertThatThrownBy(() -> uploads.upload(7L, OrganizerDocumentType.ID_CARD_BACK, file))
                .isInstanceOf(OrganizerApplicationValidationException.class);
        verify(storage, never()).storeVerifiedIdentity(any(), any(), any());
        verify(documents, never()).saveAndFlush(any());
    }

    @Test void legacyUploadEndpointAlsoRejectsACardWhoseNameDoesNotMatchTheSavedRepresentative() {
        when(users.findById(7L)).thenReturn(Optional.of(profile.getOrganizer()));
        when(storage.inspectIdentityPhoto(any(), eq(OrganizerDocumentType.ID_CARD_FRONT), isNull()))
                .thenReturn("TRẦN VĂN BÌNH");
        var uploads = new OrganizerVerificationDocumentService(users, profiles, documents, storage);
        var file = new org.springframework.mock.web.MockMultipartFile("file", "front.png", "image/png", new byte[] {1});
        assertThatThrownBy(() -> uploads.upload(7L, OrganizerDocumentType.ID_CARD_FRONT, file))
                .isInstanceOf(OrganizerApplicationValidationException.class);
        verify(storage, never()).storeVerifiedIdentity(any(), any(), any());
        verify(documents, never()).saveAndFlush(any());
    }
}
