package base.api.shared.security.turnstile;

/**
 * Minimal request body carrying a Cloudflare Turnstile token for action endpoints without prior payload fields.
 */
public record TurnstileTokenRequestDto(String turnstileToken) {
}
