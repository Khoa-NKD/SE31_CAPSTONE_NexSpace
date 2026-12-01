package base.api.shared.security.turnstile;

import lombok.Getter;
import lombok.RequiredArgsConstructor;

/**
 * Supported Cloudflare Turnstile action identifiers enforced server-side per protected endpoint.
 */
@Getter
@RequiredArgsConstructor
public enum TurnstileAction {
    REGISTER("register"),
    LOGIN("login"),
    FORGOT_PASSWORD("forgot_password"),
    RESEND_OTP("resend_otp"),
    ORGANIZER_REGISTRATION("organizer_registration"),
    CREATE_BOOKING("create_booking");

    private final String actionValue;
}
