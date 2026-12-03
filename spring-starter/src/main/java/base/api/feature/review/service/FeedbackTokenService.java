package base.api.feature.review.service;

import base.api.feature.review.exception.FeedbackTokenException;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;

import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.time.Instant;
import java.util.Base64;

/**
 * Sinh và xác thực Signed Token (HMAC-SHA256) cho Feedback qua Gmail, tách biệt hoàn toàn với JWT secret.
 */
@Service
public class FeedbackTokenService {

    private static final String HMAC_ALG = "HmacSHA256";
    private final byte[] signingKeyBytes;

    public FeedbackTokenService(
            @Value("${app.feedback.token-encryption-key:}") String configuredKey) {
        if (configuredKey != null && !configuredKey.isBlank()) {
            this.signingKeyBytes = sha256(configuredKey.getBytes(StandardCharsets.UTF_8));
        } else {
            byte[] random = new byte[32];
            new SecureRandom().nextBytes(random);
            this.signingKeyBytes = random;
        }
    }

    public String generateToken(Long bookingId, long ttlDays) {
        if (bookingId == null) {
            throw new IllegalArgumentException("bookingId must not be null");
        }
        long expEpochSeconds = Instant.now().plusSeconds(Math.max(1, ttlDays) * 86400L).getEpochSecond();
        String payload = bookingId + "." + expEpochSeconds;
        String encodedPayload = Base64.getUrlEncoder().withoutPadding()
                .encodeToString(payload.getBytes(StandardCharsets.UTF_8));
        String sig = sign(encodedPayload);
        return encodedPayload + "." + sig;
    }

    public Long verifyAndExtractBookingId(String rawToken) {
        if (rawToken == null || rawToken.isBlank()) {
            throw new FeedbackTokenException(HttpStatus.BAD_REQUEST, "INVALID_TOKEN",
                    "Liên kết đánh giá không hợp lệ.");
        }
        String[] parts = rawToken.trim().split("\\.");
        if (parts.length != 2) {
            throw new FeedbackTokenException(HttpStatus.BAD_REQUEST, "INVALID_TOKEN",
                    "Liên kết đánh giá không hợp lệ.");
        }
        String encodedPayload = parts[0];
        String providedSig = parts[1];
        String expectedSig = sign(encodedPayload);

        if (!MessageDigest.isEqual(
                providedSig.getBytes(StandardCharsets.UTF_8),
                expectedSig.getBytes(StandardCharsets.UTF_8))) {
            throw new FeedbackTokenException(HttpStatus.BAD_REQUEST, "INVALID_TOKEN",
                    "Liên kết đánh giá không hợp lệ.");
        }

        try {
            String payload = new String(Base64.getUrlDecoder().decode(encodedPayload), StandardCharsets.UTF_8);
            String[] fields = payload.split("\\.");
            if (fields.length != 2) {
                throw new FeedbackTokenException(HttpStatus.BAD_REQUEST, "INVALID_TOKEN",
                        "Liên kết đánh giá không hợp lệ.");
            }
            Long bookingId = Long.parseLong(fields[0]);
            long expEpochSeconds = Long.parseLong(fields[1]);
            if (Instant.now().getEpochSecond() > expEpochSeconds) {
                throw new FeedbackTokenException(HttpStatus.GONE, "TOKEN_EXPIRED",
                        "Liên kết đánh giá đã hết hạn.");
            }
            return bookingId;
        } catch (FeedbackTokenException ex) {
            throw ex;
        } catch (Exception ex) {
            throw new FeedbackTokenException(HttpStatus.BAD_REQUEST, "INVALID_TOKEN",
                    "Liên kết đánh giá không hợp lệ.");
        }
    }

    private String sign(String data) {
        try {
            Mac mac = Mac.getInstance(HMAC_ALG);
            mac.init(new SecretKeySpec(signingKeyBytes, HMAC_ALG));
            byte[] raw = mac.doFinal(data.getBytes(StandardCharsets.UTF_8));
            return Base64.getUrlEncoder().withoutPadding().encodeToString(raw);
        } catch (Exception ex) {
            throw new IllegalStateException("Cannot sign feedback token", ex);
        }
    }

    private static byte[] sha256(byte[] input) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(input);
        } catch (Exception ex) {
            throw new IllegalStateException("SHA-256 unavailable", ex);
        }
    }
}
