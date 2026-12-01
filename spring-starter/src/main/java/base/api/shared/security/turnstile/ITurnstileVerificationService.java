package base.api.shared.security.turnstile;

import jakarta.servlet.http.HttpServletRequest;

/**
 * Centralized server-side verification contract for Cloudflare Turnstile tokens.
 */
public interface ITurnstileVerificationService {

    /**
     * Verifies a Turnstile token from an HTTP request against the server-expected action.
     */
    void verify(String token, TurnstileAction expectedAction, HttpServletRequest request);

    /**
     * Verifies a Turnstile token against the server-expected action and optional resolved client IP.
     */
    void verify(String token, TurnstileAction expectedAction, String remoteIp);
}
