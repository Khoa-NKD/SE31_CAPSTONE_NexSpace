package base.api.feature.organizer.service;

import java.awt.Color;
import java.awt.Rectangle;
import java.awt.image.BufferedImage;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.security.MessageDigest;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HexFormat;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import org.springframework.core.io.ClassPathResource;

/** Read accented names from a labelled image region; require repeated exact OCR agreement, never a fuzzy name match. */
final class OrganizerIdentityNameOcr {
    private static final String MODEL_SHA256 = "b6b49293d95d0b6dbd8780174627e82c75be957b6f4ed9862155540d6b00bb45";
    private static Path modelDirectory;
    private OrganizerIdentityNameOcr() {}

    static synchronized Path modelDirectory() {
        if (modelDirectory != null) return modelDirectory;
        try (var source = new ClassPathResource("ocr/tessdata-best-vie/vie.traineddata").getInputStream()) {
            byte[] bytes = source.readAllBytes();
            if (!HexFormat.of().formatHex(MessageDigest.getInstance("SHA-256").digest(bytes)).equals(MODEL_SHA256))
                throw new IllegalStateException("Bundled Vietnamese OCR model failed its integrity check");
            Path directory = Files.createTempDirectory("nexspace-vietnamese-ocr-");
            Path model = directory.resolve("vie.traineddata");
            Files.write(model, bytes);
            directory.toFile().deleteOnExit(); model.toFile().deleteOnExit();
            modelDirectory = directory;
            return directory;
        } catch (IOException | java.security.NoSuchAlgorithmException failure) {
            throw new OrganizerIdentityCheckUnavailableException("Identity photo checking is not configured on this server. Contact support.");
        }
    }

    static String read(BufferedImage image, String executable, String generalName) {
        return read(image, executable, generalName, null, null);
    }

    static String read(BufferedImage image, String executable, String generalName,
            OrganizerIdentityQr.Reading qr, String printedNumber) {
        if (qr != null && OrganizerIdentityQr.matchesPrinted(qr, printedNumber, generalName)) return qr.holderName();
        String tsv = OrganizerIdentityImageCheck.readVietnamese(image, executable, "11", true);
        var words = words(tsv, image.getWidth(), image.getHeight());
        var lines = new LinkedHashMap<String, List<Word>>();
        for (var word : words) lines.computeIfAbsent(word.line(), ignored -> new ArrayList<>()).add(word);
        // Sparse-page OCR can emit the name block before its label. Reconstruct visual reading order.
        var orderedLines = lines.values().stream()
                .sorted(Comparator.comparingInt(line -> line.stream().mapToInt(word -> word.bounds().y).min().orElse(0)))
                .map(line -> String.join(" ", line.stream().sorted(Comparator.comparingInt(word -> word.bounds().x))
                        .map(Word::text).toList())).toList();
        String labelledName = labelledName(orderedLines);
        String reference = labelledName == null ? generalName : labelledName;
        if (reference == null) return null;
        Rectangle region = locate(words, reference);
        if (region == null) return null;
        if (qr != null) return OrganizerIdentityQr.resolveName(qr, printedNumber, reference);
        var votes = new LinkedHashMap<String, Integer>();
        // Different luminance cutoffs suppress card security patterns without adding or guessing accents.
        for (int threshold : new int[] {160, 145, 175}) {
            String candidate = OrganizerIdentityImageCheck.readVietnamese(prepare(image, region, threshold), executable, "7", false)
                    .replaceAll("^[^\\p{L}\\p{M}]+|[^\\p{L}\\p{M}]+$", "").trim();
            String normalized = OrganizerIdentityName.normalize(candidate);
            // Accent-insensitive folding locates the same OCR region only. Acceptance still compares every accent.
            if (normalized.length() > 100 || !normalized.matches("[\\p{L}\\p{M} '’\\-]+")
                    || !fold(normalized).equals(fold(reference))) continue;
            int count = votes.merge(normalized, 1, Integer::sum);
            if (count >= 2) return normalized;
        }
        return null;
    }

    static String labelledName(List<String> orderedLines) {
        var candidates = new java.util.LinkedHashSet<String>();
        for (int index=0; index<orderedLines.size(); index++) {
            // A single labelled name line must not absorb nearby portrait/security-pattern noise.
            String window = String.join("\n", orderedLines.subList(index, Math.min(index+2,orderedLines.size())));
            String candidate = OrganizerIdentityName.extract(window);
            if (candidate != null) candidates.add(OrganizerIdentityName.normalize(candidate));
        }
        return candidates.size()==1?candidates.iterator().next():null;
    }

    private record Word(String text, String line, Rectangle bounds) {}

    private static List<Word> words(String tsv, int width, int height) {
        var words = new ArrayList<Word>();
        for (String row : tsv.lines().toList()) {
            String[] fields = row.split("\t", 12);
            if (fields.length != 12 || !fields[0].equals("5") || fields[11].isBlank()) continue;
            try {
                int x = Integer.parseInt(fields[6]), y = Integer.parseInt(fields[7]);
                int w = Integer.parseInt(fields[8]), h = Integer.parseInt(fields[9]);
                if (x < 0 || y < 0 || w < 1 || h < 1 || (long)x + w > width || (long)y + h > height) continue;
                words.add(new Word(fields[11], String.join("/", fields[1], fields[2], fields[3], fields[4]), new Rectangle(x,y,w,h)));
            } catch (NumberFormatException ignored) { /* Reject malformed engine coordinates without exposing raw OCR text. */ }
        }
        return words;
    }

    private static Rectangle locate(List<Word> words, String name) {
        String expected = fold(name);
        Rectangle found = null;
        for (int start = 0; start < words.size(); start++) {
            var candidate = new StringBuilder();
            Rectangle bounds = null;
            for (int end = start; end < Math.min(words.size(), start + 12); end++) {
                var word = words.get(end);
                String part = fold(word.text());
                if (part.isEmpty()) continue;
                if (!candidate.isEmpty()) candidate.append(' ');
                candidate.append(part);
                bounds = bounds == null ? new Rectangle(word.bounds()) : bounds.union(word.bounds());
                if (candidate.toString().equals(expected)) {
                    if (found != null && !found.equals(bounds)) return null; // Ambiguous duplicated names need a clearer photo.
                    found = bounds;
                    break;
                }
                if (candidate.length() >= expected.length()) break;
            }
        }
        return found;
    }

    private static String fold(String value) {
        return Normalizer.normalize(value, Normalizer.Form.NFD).replaceAll("\\p{M}", "")
                .replace('đ', 'd').replace('Đ', 'D').replaceAll("[^\\p{L}\\s]", " ")
                .replaceAll("\\s+", " ").trim().toUpperCase(Locale.ROOT);
    }

    private static BufferedImage prepare(BufferedImage image, Rectangle bounds, int threshold) {
        int paddingX = Math.max(12, (int)(bounds.height*0.45)), paddingY = Math.max(2, bounds.height / 12);
        int x = Math.max(0, bounds.x-paddingX), y = Math.max(0, bounds.y-paddingY);
        // Keep accent marks, but exclude adjacent field labels from this single-line OCR pass.
        int w = Math.min(image.getWidth()-x, bounds.width+paddingX+Math.max(paddingX,(int)(bounds.height*1.4)));
        int h = Math.min(image.getHeight()-y, bounds.height+paddingY+Math.max(paddingY,bounds.height/4));
        double scale = Math.min(3.0, Math.min(2400.0/w, 400.0/h));
        int scaledWidth = Math.max(1,(int)(w*scale)), scaledHeight = Math.max(1,(int)(h*scale));
        var result = new BufferedImage(scaledWidth+80, scaledHeight+100, BufferedImage.TYPE_INT_RGB);
        var graphics = result.createGraphics();
        try {
            graphics.setColor(Color.WHITE); graphics.fillRect(0,0,result.getWidth(),result.getHeight());
        } finally { graphics.dispose(); }
        // Nearest-neighbour scaling preserves small stacked Vietnamese diacritics after thresholding.
        for (int row=0; row<scaledHeight; row++) {
            for (int column=0; column<scaledWidth; column++) {
                int color = image.getRGB(x+Math.min(w-1,(int)(column/scale)), y+Math.min(h-1,(int)(row/scale)));
                int luminance = (((color>>16)&255)*299+((color>>8)&255)*587+(color&255)*114)/1000;
                result.setRGB(column+40,row+50,luminance<threshold?Color.BLACK.getRGB():Color.WHITE.getRGB());
            }
        }
        return result;
    }
}
