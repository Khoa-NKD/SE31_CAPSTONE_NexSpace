package base.api.feature.organizer.service;

import static org.assertj.core.api.Assertions.*;

import base.api.shared.exception.BadRequestException;
import com.google.zxing.BarcodeFormat;
import com.google.zxing.EncodeHintType;
import com.google.zxing.qrcode.QRCodeWriter;
import java.awt.image.BufferedImage;
import java.util.Map;
import org.junit.jupiter.api.Test;

class OrganizerIdentityQrTest {
    private static final String PAYLOAD = "012345678901||Nguyễn Văn An|01011990|Nam|12 Test Street|01012020";

    @Test void decodesAccentedNamesFromPixelsWithoutAnExternalService() throws Exception {
        var result = OrganizerIdentityQr.read(qr(PAYLOAD));
        assertThat(result).isNotNull();
        assertThat(result.number()).isEqualTo("012345678901");
        assertThat(result.holderName()).isEqualTo("NGUYỄN VĂN AN");
        assertThat(result.toString()).doesNotContain("012345678901", "NGUYỄN");
    }

    @Test void qrCanCorrectAnOcrAccentOnlyWhenPrintedNumberAndAllNameLettersAgree() {
        var qr = OrganizerIdentityQr.parse(PAYLOAD);
        String name = OrganizerIdentityQr.resolveName(qr, "012345678901", "NGUYÊN VĂN AN");
        assertThat(OrganizerIdentityQr.matchesPrinted(qr, "012345678901", "NGUYÊN VĂN AN")).isTrue();
        assertThat(OrganizerIdentityQr.matchesPrinted(qr, "112345678901", "NGUYÊN VĂN AN")).isFalse();
        assertThat(OrganizerIdentityQr.matchesPrinted(qr, "012345678901", "TRẦN VĂN BÌNH")).isFalse();
        assertThatCode(() -> OrganizerIdentityName.requireMatch("nguyễn VĂN An", name)).doesNotThrowAnyException();
        assertThatCode(() -> OrganizerIdentityName.requireMatch("Nguyen Văn An", name)).doesNotThrowAnyException();
        assertThatThrownBy(() -> OrganizerIdentityQr.resolveName(qr, "112345678901", "NGUYỄN VĂN AN"))
                .isInstanceOf(BadRequestException.class).hasMessage(OrganizerIdentityQr.MISMATCH);
        assertThatThrownBy(() -> OrganizerIdentityQr.resolveName(qr, "012345678901", "TRẦN VĂN BÌNH"))
                .isInstanceOf(BadRequestException.class).hasMessage(OrganizerIdentityQr.MISMATCH);
        assertThatThrownBy(() -> OrganizerIdentityQr.resolveName(qr, null, "NGUYỄN VĂN AN"))
                .isInstanceOf(BadRequestException.class);
    }

    @Test void malformedOrUnrelatedPayloadsCannotSupplyAnIdentityName() {
        assertThat(OrganizerIdentityQr.parse("https://example.test")).isNull();
        assertThat(OrganizerIdentityQr.parse(PAYLOAD.replace("01011990", "31021990"))).isNull();
        assertThat(OrganizerIdentityQr.parse(PAYLOAD + "|another field")).isNull();
        assertThat(OrganizerIdentityQr.parse(PAYLOAD.replace("Nguyễn Văn An", "Nguyễn Văn An\n"))).isNull();
        assertThat(OrganizerIdentityQr.parse(PAYLOAD.replace("012345678901", "123"))).isNull();
    }

    @Test void theBackMrzMustStillMatchTheQrAndPrintedFrontNumber() {
        var qr = OrganizerIdentityQr.parse(PAYLOAD);
        String backNumber = OrganizerIdentityImageCheck.identityNumber("IDVNM3456789013012345678901<<0", 2);
        assertThatCode(() -> OrganizerIdentityImageCheck.requireSameNumber(qr.number(), backNumber))
                .doesNotThrowAnyException();
        String otherBack = OrganizerIdentityImageCheck.identityNumber("IDVNM3456789013112345678901<<0", 2);
        assertThatThrownBy(() -> OrganizerIdentityImageCheck.requireSameNumber(qr.number(), otherBack))
                .isInstanceOf(BadRequestException.class).hasMessageContaining("different identity numbers");
        String invalidBack = OrganizerIdentityImageCheck.identityNumber("IDVNM3456789019012345678901<<0", 2);
        assertThatThrownBy(() -> OrganizerIdentityImageCheck.requireSameNumber(qr.number(), invalidBack))
                .isInstanceOf(BadRequestException.class).hasMessageContaining("Could not compare");
    }

    @Test void aBlankImageStillNeedsTheExistingOcrChecks() {
        assertThat(OrganizerIdentityQr.read(new BufferedImage(300, 300, BufferedImage.TYPE_INT_RGB))).isNull();
    }

    @Test void aSmallQrNearThePhotoEdgeRetainsTheAccentedNameAfterLocalEnlargement() throws Exception {
        var source = qr(PAYLOAD);
        var photo = new BufferedImage(1200, 760, BufferedImage.TYPE_INT_RGB);
        var graphics = photo.createGraphics();
        try {
            graphics.setColor(java.awt.Color.WHITE);
            graphics.fillRect(0, 0, photo.getWidth(), photo.getHeight());
            graphics.drawImage(source, 1020, 12, 160, 160, null);
        } finally { graphics.dispose(); }
        assertThat(OrganizerIdentityQr.read(photo).holderName()).isEqualTo("NGUYỄN VĂN AN");
    }

    @Test void multipleCardsCannotBeCombinedIntoOneIdentityPhoto() throws Exception {
        var first = qr(PAYLOAD);
        var second = qr(PAYLOAD.replace("012345678901", "112345678901"));
        var combined = new BufferedImage(900, 450, BufferedImage.TYPE_INT_RGB);
        var graphics = combined.createGraphics();
        graphics.setColor(java.awt.Color.WHITE);
        graphics.fillRect(0, 0, 900, 450);
        graphics.drawImage(first, 20, 20, null);
        graphics.drawImage(second, 470, 20, null);
        graphics.dispose();
        assertThatThrownBy(() -> OrganizerIdentityQr.read(combined))
                .isInstanceOf(BadRequestException.class).hasMessage(OrganizerIdentityQr.MULTIPLE);
    }

    private BufferedImage qr(String payload) throws Exception {
        var matrix = new QRCodeWriter().encode(payload, BarcodeFormat.QR_CODE, 400, 400,
                Map.of(EncodeHintType.CHARACTER_SET, "UTF-8"));
        var image = new BufferedImage(matrix.getWidth(), matrix.getHeight(), BufferedImage.TYPE_INT_RGB);
        for (int y = 0; y < matrix.getHeight(); y++)
            for (int x = 0; x < matrix.getWidth(); x++)
                image.setRGB(x, y, matrix.get(x, y) ? 0xff000000 : 0xffffffff);
        return image;
    }
}
