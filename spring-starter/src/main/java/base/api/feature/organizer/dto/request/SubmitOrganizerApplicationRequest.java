package base.api.feature.organizer.dto.request;

import base.api.shared.enums.BusinessType;
import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Size;
import base.api.shared.validation.VietnamesePhone;

/** Business details for an initial application; the actor is supplied by Spring Security. */
public record SubmitOrganizerApplicationRequest(
        @NotBlank @Size(max = 255) String legalName,
        @NotNull BusinessType businessType,
        @NotBlank @Size(max = 50) String taxId,
        @NotBlank @Size(max = 100) String representativeName,
        @NotBlank @Size(max = 500) String address,
        @NotBlank @Size(max = 20) @Pattern(regexp = VietnamesePhone.PATTERN, message = VietnamesePhone.MESSAGE) String contactPhone,
        @NotBlank @Email @Size(max = 255) String contactEmail,
        @NotBlank(groups = Submission.class) @Size(max = 2000) String registrationReason,
        String turnstileToken) {
    /** Only explicit submission/resubmission requires a reason; legacy review remains valid. */
    public interface Submission {}

    public SubmitOrganizerApplicationRequest(String legalName, BusinessType businessType, String taxId,
            String representativeName, String address, String contactPhone, String contactEmail) {
        this(legalName, businessType, taxId, representativeName, address, contactPhone, contactEmail, null, null);
    }

    public SubmitOrganizerApplicationRequest(String legalName, BusinessType businessType, String taxId,
            String representativeName, String address, String contactPhone, String contactEmail,
            String registrationReason) {
        this(legalName, businessType, taxId, representativeName, address, contactPhone, contactEmail,
                registrationReason, null);
    }

    public SubmitOrganizerApplicationRequest {
        legalName = trim(legalName);
        taxId = trim(taxId);
        representativeName = trim(representativeName);
        address = trim(address);
        contactPhone = VietnamesePhone.normalize(contactPhone);
        contactEmail = trim(contactEmail);
        registrationReason = trim(registrationReason);
        turnstileToken = trim(turnstileToken);
    }

    private static String trim(String value) {
        return value == null ? null : value.trim();
    }
}
