package base.api.shared.security.turnstile;

import lombok.Getter;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;

/**
 * Standardized error codes and HTTP status mappings for Cloudflare Turnstile verification failures.
 */
@Getter
@RequiredArgsConstructor
public enum TurnstileErrorCode {
    CAPTCHA_REQUIRED(HttpStatus.BAD_REQUEST, "Vui lòng hoàn tất xác minh bảo mật CAPTCHA trước khi tiếp tục."),
    CAPTCHA_INVALID(HttpStatus.BAD_REQUEST, "Xác minh bảo mật CAPTCHA không hợp lệ. Vui lòng thử lại."),
    CAPTCHA_EXPIRED(HttpStatus.BAD_REQUEST, "Phiên xác minh CAPTCHA đã hết hạn. Vui lòng xác minh lại."),
    CAPTCHA_DUPLICATE(HttpStatus.CONFLICT, "Mã xác minh CAPTCHA đã được sử dụng. Vui lòng xác minh lại."),
    CAPTCHA_ACTION_MISMATCH(HttpStatus.FORBIDDEN, "Xác minh bảo mật không khớp với thao tác yêu cầu. Vui lòng thử lại."),
    CAPTCHA_HOSTNAME_MISMATCH(HttpStatus.FORBIDDEN, "Xác minh bảo mật không hợp lệ cho tên miền hiện tại."),
    CAPTCHA_SERVICE_UNAVAILABLE(HttpStatus.SERVICE_UNAVAILABLE, "Dịch vụ xác minh bảo mật tạm thời không khả dụng. Vui lòng thử lại sau.");

    private final HttpStatus httpStatus;
    private final String defaultMessage;
}
