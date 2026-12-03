package base.api.feature.review.event;

/**
 * Sự kiện miền phát ra sau khi một booking chuyển sang trạng thái COMPLETED hợp lệ.
 */
public record BookingCompletedEvent(Long bookingId) {
}

