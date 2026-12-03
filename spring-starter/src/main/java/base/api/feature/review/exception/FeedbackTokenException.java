package base.api.feature.review.exception;

import lombok.Getter;
import org.springframework.http.HttpStatus;

@Getter
public class FeedbackTokenException extends RuntimeException {
    private final HttpStatus status;
    private final String errorCode;

    public FeedbackTokenException(HttpStatus status, String errorCode, String message) {
        super(message);
        this.status = status;
        this.errorCode = errorCode;
    }
}

