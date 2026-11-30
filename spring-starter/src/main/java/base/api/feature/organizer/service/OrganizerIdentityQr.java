package base.api.feature.organizer.service;

import base.api.shared.exception.BadRequestException;
import com.google.zxing.BinaryBitmap;
import com.google.zxing.DecodeHintType;
import com.google.zxing.NotFoundException;
import com.google.zxing.RGBLuminanceSource;
import com.google.zxing.common.HybridBinarizer;
import com.google.zxing.multi.qrcode.QRCodeMultiReader;
import java.awt.image.BufferedImage;
import java.text.Normalizer;
import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.format.ResolverStyle;
import java.util.ArrayList;
import java.util.Locale;
import java.util.Map;

/** Decode identity data locally; QR data must also match the printed card and the other side. */
final class OrganizerIdentityQr {
    static final String MISMATCH = "The identity card QR code does not match the printed card details. Upload the original unedited photo.";
    static final String MULTIPLE = "More than one identity card QR code was found. Upload one card per photo.";
    private static final DateTimeFormatter DATE = DateTimeFormatter.ofPattern("ddMMuuuu", Locale.ROOT)
            .withResolverStyle(ResolverStyle.STRICT);

    private OrganizerIdentityQr() {}

    record Reading(String number, String holderName) {
        @Override public String toString() { return "IdentityQrReading[redacted]"; }
    }

    static Reading read(BufferedImage image) {
        var source = new RGBLuminanceSource(image.getWidth(), image.getHeight(),
                image.getRGB(0, 0, image.getWidth(), image.getHeight(), null, 0, image.getWidth()));
        var candidates = new ArrayList<Reading>();
        try {
            var results = new QRCodeMultiReader().decodeMultiple(new BinaryBitmap(new HybridBinarizer(source)),
                    Map.of(DecodeHintType.TRY_HARDER, true, DecodeHintType.CHARACTER_SET, "UTF-8"));
            for (var result : results) {
                var reading = parse(result.getText());
                if (reading != null) candidates.add(reading);
            }
        } catch (NotFoundException notReadable) {
            return null; // Cards without a readable supported QR still require the existing strict OCR checks.
        }
        if (candidates.size() > 1) throw new BadRequestException(MULTIPLE);
        return candidates.isEmpty() ? null : candidates.get(0);
    }

    static Reading parse(String payload) {
        if (payload == null || payload.length() > 1024 || payload.codePoints().anyMatch(Character::isISOControl)) return null;
        String[] fields = payload.split("\\|", -1);
        if (fields.length != 7 || !fields[0].matches("[0-9]{12}")
                || !fields[1].matches("(?:[0-9]{9}|[0-9]{12})?")
                || !validDate(fields[3]) || !validDate(fields[6])
                || fields[4].isBlank() || fields[4].length() > 20 || fields[5].isBlank()) return null;
        String name = OrganizerIdentityName.normalize(fields[2]);
        if (name.length() < 3 || name.length() > 100 || !name.contains(" ")
                || !name.matches("[\\p{L}\\p{M} '’\\-]+")) return null;
        return new Reading(fields[0], name);
    }

    static String resolveName(Reading qr, String printedNumber, String printedName) {
        if (printedNumber == null || printedName == null)
            throw new BadRequestException(OrganizerIdentityName.UNREADABLE);
        // Folding applies only between two readings of the same printed card. Applicant matching remains exact.
        if (!matchesPrinted(qr, printedNumber, printedName))
            throw new BadRequestException(MISMATCH);
        return qr.holderName();
    }

    static boolean matchesPrinted(Reading qr, String printedNumber, String printedName) {
        return printedNumber != null && printedName != null && qr.number().equals(printedNumber)
                && letters(qr.holderName()).equals(letters(printedName));
    }

    private static String letters(String name) {
        return Normalizer.normalize(OrganizerIdentityName.normalize(name), Normalizer.Form.NFD)
                .replaceAll("\\p{M}", "").replace('Đ', 'D');
    }

    private static boolean validDate(String value) {
        if (!value.matches("[0-9]{8}")) return false;
        try {
            LocalDate.parse(value, DATE);
            return true;
        } catch (DateTimeParseException invalidDate) {
            return false;
        }
    }
}
