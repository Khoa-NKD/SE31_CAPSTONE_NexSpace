package base.api.feature.organizer.service;

import base.api.feature.organizer.dto.request.SaveOrganizerDraftRequest;
import base.api.feature.organizer.dto.request.SubmitOrganizerApplicationRequest;
import base.api.feature.organizer.dto.request.UpdateOrganizerBusinessProfileRequest;
import base.api.shared.enums.BusinessType;
import jakarta.validation.Validation;
import java.util.List;
import org.junit.jupiter.api.Test;
import static org.assertj.core.api.Assertions.assertThat;

class OrganizerVietnamesePhoneValidationTest {
    private List<Object> requests(String phone) {
        return List.of(
                new SaveOrganizerDraftRequest(null, null, null, null, null, phone, null),
                new SubmitOrganizerApplicationRequest("Company", BusinessType.LIMITED_LIABILITY, "0400000123",
                        "Representative", "12 Test Street", phone, "contact@example.test"),
                new UpdateOrganizerBusinessProfileRequest("12 Test Street", "contact@example.test", phone));
    }

    @Test void acceptsValidDomesticInternationalAndFormattedNumbersInEveryOrganizerWritePath() {
        try (var factory = Validation.buildDefaultValidatorFactory()) {
            for (String value : List.of("0901234567", "+84901234567", " 0901234567 ", "090 123 4567", "+84 90 123 4567",
                    "0321234567", "0522234567", "0559123456", "0561234567", "0701234567", "0761234567",
                    "0811234567", "0896123456", "0991123456", "02431234567", "02831234567", "02363888888", "+842363888888")) {
                for (var request : requests(value)) assertThat(factory.getValidator().validate(request)).as(value).isEmpty();
            }
        }
    }

    @Test void rejectsRandomOrMalformedNumbersEvenWhenFrontendValidationIsBypassed() {
        try (var factory = Validation.buildDefaultValidatorFactory()) {
            for (String value : List.of("0000000000", "1111111111", "1234567890", "01234567890", "090123456", "09012345678",
                    "+840901234567", "84901234567", "+1901234567", "0501234567", "0711234567", "0891123456", "0992123456",
                    "02011234567", "090ABC4567", "090--1234567", "090..1234567", "0901234567#1", "0901234567\n123", "０９０１２３４５６７", "+84+901234567")) {
                for (var request : requests(value)) assertThat(factory.getValidator().validate(request))
                        .as(value).extracting(error -> error.getPropertyPath().toString()).contains("contactPhone");
            }
            assertThat(factory.getValidator().validate(new SaveOrganizerDraftRequest(null, null, null, null, null, "", null))).isEmpty();
            for (var request : requests(" ").subList(1, 3)) assertThat(factory.getValidator().validate(request))
                    .extracting(error -> error.getPropertyPath().toString()).contains("contactPhone");
        }
    }
}
