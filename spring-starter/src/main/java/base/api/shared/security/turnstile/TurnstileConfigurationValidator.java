package base.api.shared.security.turnstile;

import jakarta.annotation.PostConstruct;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.core.env.Environment;
import org.springframework.core.env.Profiles;
import org.springframework.stereotype.Component;

/**
 * Validates Cloudflare Turnstile security configuration at application startup.
 */
@Slf4j
@Component
@RequiredArgsConstructor
public class TurnstileConfigurationValidator {

    private final TurnstileProperties properties;
    private final Environment environment;

    @PostConstruct
    public void validate() {
        boolean isProd = environment.acceptsProfiles(Profiles.of("prod", "production"));
        if (isProd) {
            if (!properties.isEnabled()) {
                throw new IllegalStateException("Turnstile CAPTCHA cannot be disabled in production");
            }
            if (properties.getSecretKey() == null || properties.getSecretKey().isBlank()) {
                throw new IllegalStateException("TURNSTILE_SECRET_KEY must be configured in production");
            }
            if (properties.isCloudflareTestSecretKey()) {
                throw new IllegalStateException("Cloudflare test secret keys are not allowed in production");
            }
            if (properties.getAllowedHostnameSet().isEmpty()) {
                throw new IllegalStateException("TURNSTILE_ALLOWED_HOSTNAMES must be configured in production");
            }
            log.info("[TURNSTILE] Production configuration validated (allowedHostnamesCount={})",
                    properties.getAllowedHostnameSet().size());
            return;
        }

        if (properties.isEnabled() && (properties.getSecretKey() == null || properties.getSecretKey().isBlank())) {
            log.error("[TURNSTILE] Turnstile is enabled in non-production profile, but secretKey is missing. Protected endpoints will fail closed with 503.");
        } else {
            log.info("[TURNSTILE] Configuration initialized (enabled={}, allowedHostnamesCount={})",
                    properties.isEnabled(), properties.getAllowedHostnameSet().size());
        }
    }
}
