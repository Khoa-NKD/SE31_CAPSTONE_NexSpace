package base.api.shared.validation;

/** Ordinary Vietnamese mobile and geographic landline numbers; ownership requires separate verification. */
public final class VietnamesePhone {
    private VietnamesePhone() {}
    public static final String MESSAGE = "Enter a valid Vietnamese mobile or landline number (0… or +84…).";
    // Keep aligned with FE vietnamese-phone.ts. VN ranges from Google's libphonenumber metadata, 2026-12-04.
    // https://github.com/google/libphonenumber/blob/master/resources/PhoneNumberMetadata.xml
    public static final String PATTERN = "(?:0|\\+84)(?:(?:3\\d|7[06-9]|5[1689]|8[1-8]|9[0-8])\\d{7}|(?:52[238]|559|89[6-9]|99[013-9])\\d{6}|2(?:0[3-9]|1[0-689]|2[0-25-9]|[38][2-9]|4[2-8]|5[124-9]|6[0-39]|7[0-7]|9[0-4679])\\d{7})";

    /** Preserve invalid input so Bean Validation rejects it instead of silently repairing arbitrary text. */
    public static String normalize(String value) {
        if (value == null) return null;
        String input = value.trim();
        if (input.isEmpty()) return null;
        if (input.length() > 20 || !input.matches("(?:\\+84[ .-]?|0)[0-9]+(?:[ .-][0-9]+)*")) return input;
        return input.replaceAll("[ .-]", "");
    }
}
