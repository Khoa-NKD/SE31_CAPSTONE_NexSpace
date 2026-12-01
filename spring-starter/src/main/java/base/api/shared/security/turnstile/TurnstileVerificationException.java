package base.api.shared.security.turnstile;

import lombok.Getter;
import org.springframework.http.HttpStatus;

/**
 * Exception thrown when Cloudflare Turnstile verification fails or the verification service is unavailable.
 */
@Getter
public class TurnstileVerificationException extends RuntimeException {

    private final TurnstileErrorCode errorCode;

    public TurnstileVerificationException(TurnstileErrorCode errorCode) {
        super(errorCode.getDefaultMessage());
        this.errorCode = errorCode;
    }

    public TurnstileVerificationException(TurnstileErrorCode errorCode, String message) {
        super(message != null && !message.isBlank() ? message : errorCode.getDefaultMessage());
        this.errorCode = errorCode;
    }

    public HttpStatus getHttpStatus() {
        return errorCode.getHttpStatus();
    }
}
