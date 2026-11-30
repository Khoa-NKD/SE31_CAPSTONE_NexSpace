package base.api.feature.organizer.service;

import java.nio.file.Files;
import java.security.MessageDigest;
import java.util.HexFormat;
import org.junit.jupiter.api.Test;
import static org.assertj.core.api.Assertions.*;

class OrganizerIdentityNameOcrTest {
    @Test void portraitNoiseAfterTheNameDoesNotBecomePartOfTheName() {
        assertThat(OrganizerIdentityNameOcr.labelledName(java.util.List.of(
                "Họ và tên / Full name:", "NGUYỄN VĂN AN", ". su", "Ngày sinh / Date of birth:")))
                .isEqualTo("NGUYỄN VĂN AN");
    }

    @Test void theSamePinnedVietnameseModelIsAvailableInThePackagedApplication() throws Exception {
        var directory = OrganizerIdentityNameOcr.modelDirectory();
        byte[] bytes = Files.readAllBytes(directory.resolve("vie.traineddata"));
        assertThat(HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes)))
                .isEqualTo("b6b49293d95d0b6dbd8780174627e82c75be957b6f4ed9862155540d6b00bb45");
        assertThat(OrganizerIdentityNameOcr.modelDirectory()).isEqualTo(directory);
    }

    @Test void accentCorrectionsStillRequireTheExactFullNameAfterOcr() {
        assertThatCode(() -> OrganizerIdentityName.requireMatch("nguyễn HUY Vũ", "NGUYỄN HUY VŨ"))
                .doesNotThrowAnyException();
        assertThatThrownBy(() -> OrganizerIdentityName.requireMatch("Nguyên Huy Vũ", "NGUYỄN HUY VŨ"))
                .isInstanceOf(OrganizerApplicationValidationException.class);
        assertThatThrownBy(() -> OrganizerIdentityName.requireMatch("Nguyễn Huy Vũ Anh", "NGUYỄN HUY VŨ"))
                .isInstanceOf(OrganizerApplicationValidationException.class);
    }
}
