package base.api.feature.organizer.service;

import java.text.Normalizer;
import java.util.LinkedHashMap;
import java.util.Locale;
import java.util.regex.Pattern;

/** Extract only the labelled full-name field; never use fuzzy matching to accept another person. */
final class OrganizerIdentityName {
    static final String UNREADABLE = "Could not read the full name on the identity card. Upload a clearer front photo.";
    static final String MISMATCH = "The representative name must match the full name on the identity card.";
    static final String BACK_UNREADABLE = "Could not read the full name in the back MRZ. Upload a clearer back photo.";
    static final String BACK_MISMATCH = "The representative name must match the full name in the back MRZ.";
    static final String ACCENT_EVIDENCE_REQUIRED = "The back MRZ has no accents. Add the matching front photo or a readable QR to verify the entered accents.";
    private static final Pattern LABEL = Pattern.compile("(?:ho\\s*,?\\s*(?:(?:chu\\s+dem\\s+va|va)\\s+)?ten|full\\s+name)");
    private static final Pattern NEXT_FIELD = Pattern.compile("(?:ngay\\s*(?:thang\\s*nam\\s*)?sinh|date\\s+of\\s+birth|gioi\\s+tinh|sex\\b|quoc\\s+tich|nationality|que\\s+quan|noi\\s+(?:thuong\\s+tru|cu\\s+tru|sinh)|place\\s+of|co\\s+gia\\s+tri|date\\s+of\\s+expiry)");

    private OrganizerIdentityName() {}

    static String normalize(String name) {
        return name == null ? "" : Normalizer.normalize(name, Normalizer.Form.NFC)
                .replaceAll("[\\s\\p{Z}]+", " ").trim().toUpperCase(Locale.ROOT);
    }

    private static String foldLabels(String text) {
        return Normalizer.normalize(text, Normalizer.Form.NFD).replaceAll("\\p{M}", "")
                .replace('đ', 'd').replace('Đ', 'D').toLowerCase(Locale.ROOT);
    }

    static String extract(String text) {
        if (text == null) return null;
        var lines = Normalizer.normalize(text, Normalizer.Form.NFC).lines().toList();
        var candidates = new LinkedHashMap<String, String>();
        for (int index = 0; index < lines.size(); index++) {
            var label = LABEL.matcher(foldLabels(lines.get(index)));
            if (!label.find()) continue;
            int start = label.end();
            while (label.find()) start = label.end();
            var candidate = new StringBuilder();
            for (int row = index; row < Math.min(lines.size(), index + 4); row++) {
                String part = row == index ? lines.get(row).substring(start) : lines.get(row);
                var repeatedLabel = LABEL.matcher(foldLabels(part));
                if (repeatedLabel.find()) part = part.substring(repeatedLabel.end());
                var nextField = NEXT_FIELD.matcher(foldLabels(part));
                boolean stop = nextField.find();
                if (stop) part = part.substring(0, nextField.start());
                part = part.replaceAll("^[\\s\\p{Z}:/|.-]+|[\\s\\p{Z}:/|.]+$", "");
                if (!part.isBlank()) {
                    if (!part.matches("[\\p{L}\\p{M}\\s\\p{Z}'’\\-]+")) break;
                    if (!candidate.isEmpty()) candidate.append(' ');
                    candidate.append(part);
                }
                if (stop) break;
            }
            String name = normalize(candidate.toString());
            if (name.length() >= 3 && name.length() <= 100 && name.contains(" ")) candidates.put(name, candidate.toString());
        }
        return candidates.size() == 1 ? candidates.values().iterator().next() : null;
    }

    static void requireMatch(String submitted, String recognized) {
        if (normalize(submitted).isEmpty()) return; // Drafts may receive the card before the name is entered.
        if (recognized == null || recognized.isBlank())
            throw new OrganizerApplicationValidationException(java.util.Map.of("representativeName", UNREADABLE));
        if (!matches(submitted, recognized))
            throw new OrganizerApplicationValidationException(java.util.Map.of("representativeName", MISMATCH));
    }

    static String mrzForm(String name) {
        return Normalizer.normalize(normalize(name), Normalizer.Form.NFD).replaceAll("\\p{M}", "").replace('Đ', 'D');
    }

    /** Omitted marks are allowed; supplied marks must agree with the card at the same letter. */
    static boolean matches(String submitted, String recognized) {
        if (normalize(submitted).isEmpty() || !Character.isLetter(normalize(submitted).codePointAt(0))) return false;
        if (!mrzForm(submitted).equals(mrzForm(recognized))) return false;
        var letters = Pattern.compile("[^\\p{M}]\\p{M}*");
        var entered = letters.matcher(Normalizer.normalize(normalize(submitted), Normalizer.Form.NFD));
        var reference = letters.matcher(Normalizer.normalize(normalize(recognized), Normalizer.Form.NFD));
        while (entered.find()) {
            if (!reference.find()) return false;
            String part = entered.group(), target = reference.group();
            if (part.charAt(0) == 'Đ' && target.charAt(0) != 'Đ') return false;
            if (part.substring(1).codePoints().distinct().count() != part.substring(1).codePointCount(0, part.length() - 1)) return false;
            if (part.substring(1).codePoints().anyMatch(mark -> target.indexOf(mark) < 0)) return false;
        }
        return !reference.find();
    }

    static void requireMrzMatch(String submitted, String recognized) {
        if (normalize(submitted).isEmpty()) return;
        if (recognized == null || recognized.isBlank())
            throw new OrganizerApplicationValidationException(java.util.Map.of("representativeName", BACK_UNREADABLE));
        if (!mrzForm(submitted).equals(mrzForm(recognized)))
            throw new OrganizerApplicationValidationException(java.util.Map.of("representativeName", BACK_MISMATCH));
        if (normalize(recognized).equals(mrzForm(recognized)) && !normalize(submitted).equals(mrzForm(submitted)))
            throw new OrganizerApplicationValidationException(java.util.Map.of("representativeName", ACCENT_EVIDENCE_REQUIRED));
        if (!matches(submitted, recognized))
            throw new OrganizerApplicationValidationException(java.util.Map.of("representativeName", BACK_MISMATCH));
    }
}
