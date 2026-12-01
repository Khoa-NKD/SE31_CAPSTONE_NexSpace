package base.api.shared.security.turnstile;

import com.fasterxml.jackson.core.JsonProcessingException;
import com.fasterxml.jackson.databind.ObjectMapper;
import jakarta.servlet.http.HttpServletRequest;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.env.Environment;
import org.springframework.core.env.Profiles;
import org.springframework.stereotype.Service;

import java.io.IOException;
import java.net.URI;
import java.net.URLEncoder;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.net.http.HttpTimeoutException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.time.Clock;
import java.time.Duration;
import java.time.Instant;
import java.time.OffsetDateTime;
import java.time.format.DateTimeParseException;
import java.util.HexFormat;
import java.util.List;
import java.util.Locale;
import java.util.Set;
import java.util.UUID;
import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicLong;

/**
 * Centralized server-side verification service for Cloudflare Turnstile tokens.
 */
@Slf4j
@Service
public class TurnstileVerificationServiceImpl implements ITurnstileVerificationService {

    private static final int MAX_CACHE_SIZE = 50_000;
    private static final long CACHE_EXPIRY_GRACE_SECONDS = 60;
    private static final long CLEANUP_INTERVAL = 256;

    private final TurnstileProperties properties;
    private final ObjectMapper objectMapper;
    private final Environment environment;
    private final HttpClient httpClient;
    private final Clock clock;

    private final ConcurrentHashMap<String, Instant> consumedTokenHashes = new ConcurrentHashMap<>();
    private final AtomicLong verifyCounter = new AtomicLong(0);

    @Autowired
    public TurnstileVerificationServiceImpl(
            TurnstileProperties properties,
            ObjectMapper objectMapper,
            Environment environment) {
        this(
                properties,
                objectMapper,
                environment,
                HttpClient.newBuilder()
                        .connectTimeout(Duration.ofMillis(Math.max(500, properties.getConnectTimeoutMs())))
                        .followRedirects(HttpClient.Redirect.NEVER)
                        .build(),
                Clock.systemUTC()
        );
    }

    TurnstileVerificationServiceImpl(
            TurnstileProperties properties,
            ObjectMapper objectMapper,
            Environment environment,
            HttpClient httpClient,
            Clock clock) {
        this.properties = properties;
        this.objectMapper = objectMapper;
        this.environment = environment;
        this.httpClient = httpClient;
        this.clock = clock;
    }

    @Override
    public void verify(String token, TurnstileAction expectedAction, HttpServletRequest request) {
        String remoteIp = resolveClientIp(request);
        verify(token, expectedAction, remoteIp);
    }

    @Override
    public void verify(String token, TurnstileAction expectedAction, String remoteIp) {
        if (expectedAction == null) {
            throw new IllegalArgumentException("Expected TurnstileAction must not be null");
        }

        if (!properties.isEnabled()) {
            if (isProductionProfile()) {
                log.error("[TURNSTILE] Attempted bypass while Turnstile is disabled in production profile (action={})",
                        expectedAction.getActionValue());
                throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
            }
            log.debug("[TURNSTILE] Verification skipped because app.turnstile.enabled=false (action={})",
                    expectedAction.getActionValue());
            return;
        }

        if (token == null || token.isBlank()) {
            log.warn("[TURNSTILE] Verification failed: action={} reason=CAPTCHA_REQUIRED", expectedAction.getActionValue());
            throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_REQUIRED);
        }

        String trimmedToken = token.trim();
        if (trimmedToken.length() > properties.getMaxTokenLength()) {
            log.warn("[TURNSTILE] Verification failed: action={} reason=CAPTCHA_INVALID_LENGTH length={}",
                    expectedAction.getActionValue(), trimmedToken.length());
            throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_INVALID);
        }

        String secretKey = properties.getSecretKey();
        if (secretKey == null || secretKey.isBlank()) {
            log.error("[TURNSTILE] Verification aborted: action={} reason=MISSING_SECRET_KEY", expectedAction.getActionValue());
            throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
        }

        Instant now = clock.instant();
        evictExpiredTokensIfNeeded(now);

        String tokenHash = sha256Hex(trimmedToken);
        if (consumedTokenHashes.putIfAbsent(tokenHash, now) != null) {
            log.warn("[TURNSTILE] Verification failed: action={} reason=CAPTCHA_DUPLICATE", expectedAction.getActionValue());
            throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_DUPLICATE);
        }

        long startedNanos = System.nanoTime();
        TurnstileVerificationResponse verificationResponse = callSiteverify(
                secretKey.trim(), trimmedToken, remoteIp, expectedAction, startedNanos);
        long latencyMs = elapsedMillis(startedNanos);

        validateVerificationResponse(verificationResponse, expectedAction, now, latencyMs);

        log.info("[TURNSTILE] Verification succeeded: action={} hostname={} latencyMs={}",
                expectedAction.getActionValue(),
                sanitizeForLog(verificationResponse.getHostname()),
                latencyMs);
    }

    private TurnstileVerificationResponse callSiteverify(
            String secretKey,
            String token,
            String remoteIp,
            TurnstileAction expectedAction,
            long startedNanos) {

        String idempotencyKey = UUID.randomUUID().toString();
        String formBody = buildFormBody(secretKey, token, remoteIp, idempotencyKey);
        int maxAttempts = Math.max(1, 1 + Math.max(0, properties.getMaxRetries()));
        URI verifyUri = URI.create(properties.getVerifyUrl());
        Duration requestTimeout = Duration.ofMillis(Math.max(500, properties.getRequestTimeoutMs()));

        for (int attempt = 1; attempt <= maxAttempts; attempt++) {
            HttpRequest httpRequest = HttpRequest.newBuilder(verifyUri)
                    .timeout(requestTimeout)
                    .header("Content-Type", "application/x-www-form-urlencoded")
                    .header("Accept", "application/json")
                    .POST(HttpRequest.BodyPublishers.ofString(formBody, StandardCharsets.UTF_8))
                    .build();
            try {
                HttpResponse<String> response = httpClient.send(httpRequest, HttpResponse.BodyHandlers.ofString(StandardCharsets.UTF_8));
                int status = response.statusCode();

                if (status >= 500 && attempt < maxAttempts) {
                    log.warn("[TURNSTILE] Cloudflare Siteverify returned HTTP {} (attempt {}/{}), retrying action={}",
                            status, attempt, maxAttempts, expectedAction.getActionValue());
                    continue;
                }

                if (status != 200) {
                    log.error("[TURNSTILE] Cloudflare Siteverify unavailable: action={} httpStatus={} latencyMs={}",
                            expectedAction.getActionValue(), status, elapsedMillis(startedNanos));
                    throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
                }

                String responseBody = response.body();
                if (responseBody == null || responseBody.isBlank()) {
                    log.error("[TURNSTILE] Cloudflare Siteverify returned empty body: action={} latencyMs={}",
                            expectedAction.getActionValue(), elapsedMillis(startedNanos));
                    throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
                }

                return objectMapper.readValue(responseBody, TurnstileVerificationResponse.class);
            } catch (HttpTimeoutException ex) {
                if (attempt < maxAttempts) {
                    log.warn("[TURNSTILE] Cloudflare Siteverify timeout (attempt {}/{}), retrying action={}",
                            attempt, maxAttempts, expectedAction.getActionValue());
                    continue;
                }
                log.error("[TURNSTILE] Cloudflare Siteverify timed out: action={} latencyMs={}",
                        expectedAction.getActionValue(), elapsedMillis(startedNanos));
                throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
            } catch (JsonProcessingException ex) {
                log.error("[TURNSTILE] Cloudflare Siteverify returned malformed JSON: action={} latencyMs={}",
                        expectedAction.getActionValue(), elapsedMillis(startedNanos));
                throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
            } catch (InterruptedException ex) {
                Thread.currentThread().interrupt();
                log.error("[TURNSTILE] Cloudflare Siteverify interrupted: action={} latencyMs={}",
                        expectedAction.getActionValue(), elapsedMillis(startedNanos));
                throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
            } catch (IOException ex) {
                if (attempt < maxAttempts) {
                    log.warn("[TURNSTILE] Cloudflare Siteverify I/O error (attempt {}/{}), retrying action={}",
                            attempt, maxAttempts, expectedAction.getActionValue());
                    continue;
                }
                log.error("[TURNSTILE] Cloudflare Siteverify I/O failure: action={} latencyMs={} error={}",
                        expectedAction.getActionValue(), elapsedMillis(startedNanos), ex.getClass().getSimpleName());
                throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
            }
        }

        throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
    }

    private void validateVerificationResponse(
            TurnstileVerificationResponse response,
            TurnstileAction expectedAction,
            Instant now,
            long latencyMs) {

        if (response == null) {
            log.error("[TURNSTILE] Null verification response: action={} latencyMs={}",
                    expectedAction.getActionValue(), latencyMs);
            throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
        }

        if (!response.isSuccess()) {
            TurnstileErrorCode mappedError = mapCloudflareErrorCodes(response.getErrorCodes());
            if (mappedError == TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE) {
                log.error("[TURNSTILE] Cloudflare configuration or internal error: action={} errorCodes={} latencyMs={}",
                        expectedAction.getActionValue(), response.getErrorCodes(), latencyMs);
            } else {
                log.warn("[TURNSTILE] Verification failed: action={} mappedError={} errorCodes={} latencyMs={}",
                        expectedAction.getActionValue(), mappedError.name(), response.getErrorCodes(), latencyMs);
            }
            throw new TurnstileVerificationException(mappedError);
        }

        if (response.getChallengeTs() != null && !response.getChallengeTs().isBlank()) {
            Instant challengeTime = parseChallengeTimestamp(response.getChallengeTs(), expectedAction, latencyMs);
            long ageSeconds = Duration.between(challengeTime, now).getSeconds();
            if (ageSeconds > properties.getMaxTokenAgeSeconds()) {
                log.warn("[TURNSTILE] Verification failed (expired): action={} ageSeconds={} maxAgeSeconds={} latencyMs={}",
                        expectedAction.getActionValue(), ageSeconds, properties.getMaxTokenAgeSeconds(), latencyMs);
                throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_EXPIRED);
            }
        }

        Set<String> allowedHostnames = properties.getAllowedHostnameSet();
        String actualHostname = response.getHostname() == null
                ? ""
                : response.getHostname().trim().toLowerCase(Locale.ROOT);
        if (allowedHostnames.isEmpty() || actualHostname.isEmpty() || !allowedHostnames.contains(actualHostname)) {
            log.warn("[TURNSTILE] Hostname mismatch: action={} actualHostname={} latencyMs={}",
                    expectedAction.getActionValue(), sanitizeForLog(actualHostname), latencyMs);
            throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_HOSTNAME_MISMATCH);
        }

        String actualAction = response.getAction() == null ? "" : response.getAction().trim();
        if (!expectedAction.getActionValue().equals(actualAction)) {
            log.warn("[TURNSTILE] Action mismatch: expectedAction={} actualAction={} latencyMs={}",
                    expectedAction.getActionValue(), sanitizeForLog(actualAction), latencyMs);
            throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_ACTION_MISMATCH);
        }
    }

    private TurnstileErrorCode mapCloudflareErrorCodes(List<String> errorCodes) {
        if (errorCodes == null || errorCodes.isEmpty()) {
            return TurnstileErrorCode.CAPTCHA_INVALID;
        }
        for (String code : errorCodes) {
            if ("timeout-or-duplicate".equalsIgnoreCase(code)) {
                return TurnstileErrorCode.CAPTCHA_EXPIRED;
            }
        }
        for (String code : errorCodes) {
            if ("internal-error".equalsIgnoreCase(code)
                    || "missing-input-secret".equalsIgnoreCase(code)
                    || "invalid-input-secret".equalsIgnoreCase(code)) {
                return TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE;
            }
        }
        return TurnstileErrorCode.CAPTCHA_INVALID;
    }

    private Instant parseChallengeTimestamp(String rawTs, TurnstileAction expectedAction, long latencyMs) {
        try {
            return Instant.parse(rawTs.trim());
        } catch (DateTimeParseException first) {
            try {
                return OffsetDateTime.parse(rawTs.trim()).toInstant();
            } catch (DateTimeParseException second) {
                log.error("[TURNSTILE] Unparseable challenge_ts from Cloudflare: action={} latencyMs={}",
                        expectedAction.getActionValue(), latencyMs);
                throw new TurnstileVerificationException(TurnstileErrorCode.CAPTCHA_SERVICE_UNAVAILABLE);
            }
        }
    }

    private String resolveClientIp(HttpServletRequest request) {
        if (request == null) {
            return null;
        }
        if (properties.isTrustProxyHeaders()) {
            String cfIp = request.getHeader("CF-Connecting-IP");
            if (cfIp != null && !cfIp.isBlank()) {
                return cfIp.trim();
            }
            String xff = request.getHeader("X-Forwarded-For");
            if (xff != null && !xff.isBlank()) {
                int commaIdx = xff.indexOf(',');
                return (commaIdx > 0 ? xff.substring(0, commaIdx) : xff).trim();
            }
        }
        String remoteAddr = request.getRemoteAddr();
        return (remoteAddr == null || remoteAddr.isBlank()) ? null : remoteAddr.trim();
    }

    private String buildFormBody(String secretKey, String token, String remoteIp, String idempotencyKey) {
        StringBuilder sb = new StringBuilder(256);
        appendFormField(sb, "secret", secretKey);
        appendFormField(sb, "response", token);
        appendFormField(sb, "idempotency_key", idempotencyKey);
        if (remoteIp != null && !remoteIp.isBlank()) {
            appendFormField(sb, "remoteip", remoteIp);
        }
        return sb.toString();
    }

    private static void appendFormField(StringBuilder sb, String key, String value) {
        if (!sb.isEmpty()) {
            sb.append('&');
        }
        sb.append(URLEncoder.encode(key, StandardCharsets.UTF_8));
        sb.append('=');
        sb.append(URLEncoder.encode(value, StandardCharsets.UTF_8));
    }

    private void evictExpiredTokensIfNeeded(Instant now) {
        long count = verifyCounter.incrementAndGet();
        if (count % CLEANUP_INTERVAL != 0 && consumedTokenHashes.size() < MAX_CACHE_SIZE) {
            return;
        }
        Instant cutoff = now.minusSeconds(Math.max(60, properties.getMaxTokenAgeSeconds()) + CACHE_EXPIRY_GRACE_SECONDS);
        consumedTokenHashes.entrySet().removeIf(entry -> entry.getValue().isBefore(cutoff));
        if (consumedTokenHashes.size() >= MAX_CACHE_SIZE) {
            consumedTokenHashes.clear();
        }
    }

    private boolean isProductionProfile() {
        return environment != null && environment.acceptsProfiles(Profiles.of("prod", "production"));
    }

    private static long elapsedMillis(long startedNanos) {
        return (System.nanoTime() - startedNanos) / 1_000_000L;
    }

    private static String sanitizeForLog(String value) {
        if (value == null || value.isBlank()) {
            return "<empty>";
        }
        return value.replaceAll("[\\r\\n\\t]", "_");
    }

    private static String sha256Hex(String input) {
        try {
            MessageDigest digest = MessageDigest.getInstance("SHA-256");
            byte[] hashed = digest.digest(input.getBytes(StandardCharsets.UTF_8));
            return HexFormat.of().formatHex(hashed);
        } catch (NoSuchAlgorithmException ex) {
            throw new IllegalStateException("SHA-256 algorithm not available", ex);
        }
    }
}
