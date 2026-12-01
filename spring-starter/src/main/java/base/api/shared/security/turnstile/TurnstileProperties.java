package base.api.shared.security.turnstile;

import lombok.Getter;
import lombok.Setter;
import org.springframework.boot.context.properties.ConfigurationProperties;
import org.springframework.stereotype.Component;

import java.util.Arrays;
import java.util.Locale;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * Configuration properties for Cloudflare Turnstile verification.
 */
@Getter
@Setter
@Component
@ConfigurationProperties(prefix = "app.turnstile")
public class TurnstileProperties {

    public static final Set<String> CLOUDFLARE_TEST_SECRET_KEYS = Set.of(
            "1x0000000000000000000000000000000AA",
            "2x0000000000000000000000000000000AA",
            "3x0000000000000000000000000000000AA"
    );

    private boolean enabled = true;
    private String secretKey = "";
    private String allowedHostnames = "";
    private String verifyUrl = "https://challenges.cloudflare.com/turnstile/v0/siteverify";
    private int connectTimeoutMs = 3000;
    private int requestTimeoutMs = 5000;
    private int maxRetries = 1;
    private long maxTokenAgeSeconds = 300;
    private int maxTokenLength = 2048;
    private boolean trustProxyHeaders = false;

    public Set<String> getAllowedHostnameSet() {
        if (allowedHostnames == null || allowedHostnames.isBlank()) {
            return Set.of();
        }
        return Arrays.stream(allowedHostnames.split(","))
                .map(String::trim)
                .map(s -> s.toLowerCase(Locale.ROOT))
                .filter(s -> !s.isEmpty())
                .collect(Collectors.toUnmodifiableSet());
    }

    public boolean isCloudflareTestSecretKey() {
        if (secretKey == null) {
            return false;
        }
        return CLOUDFLARE_TEST_SECRET_KEYS.contains(secretKey.trim());
    }

    @Override
    public String toString() {
        return "TurnstileProperties{"
                + "enabled=" + enabled
                + ", secretKey=" + (secretKey == null || secretKey.isBlank() ? "<empty>" : "***REDACTED***")
                + ", allowedHostnames='" + allowedHostnames + '\''
                + ", verifyUrl='" + verifyUrl + '\''
                + ", connectTimeoutMs=" + connectTimeoutMs
                + ", requestTimeoutMs=" + requestTimeoutMs
                + ", maxRetries=" + maxRetries
                + ", maxTokenAgeSeconds=" + maxTokenAgeSeconds
                + ", maxTokenLength=" + maxTokenLength
                + ", trustProxyHeaders=" + trustProxyHeaders
                + '}';
    }
}
