package base.api.feature.review.scheduler;

import base.api.feature.booking.repository.IBookingRepository;
import base.api.feature.review.service.FeedbackInvitationService;
import base.api.shared.enums.BookingStatus;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.boot.autoconfigure.condition.ConditionalOnProperty;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

import java.time.LocalDateTime;
import java.util.List;

/**
 * Job chạy ngầm kết hợp 2 cơ chế cho Feedback:
 * 1. Tự động chuyển CONFIRMED / CHECKED_IN -> COMPLETED khi hết endTime (trong cửa sổ 24 giờ gần nhất).
 * 2. Quét các đơn COMPLETED trong 24 giờ gần nhất (bao gồm đơn vừa hoàn tất hoặc chỉnh tay để test) để gửi Gmail Feedback nếu chưa gửi.
 */
@Slf4j
@Component
@RequiredArgsConstructor
@ConditionalOnProperty(name = {"app.feedback.enabled", "app.feedback.email-dispatch-enabled"}, havingValue = "true")
public class FeedbackCompletionScheduler {

    private static final List<BookingStatus> COMPLETABLE_STATUSES = List.of(
            BookingStatus.CONFIRMED,
            BookingStatus.CHECKED_IN
    );

    private final IBookingRepository bookingRepository;
    private final FeedbackInvitationService invitationService;

    @Scheduled(fixedDelayString = "${app.feedback.worker-delay-ms:30000}", initialDelay = 15000)
    public void processCompletedBookingsAndSendFeedback() {
        LocalDateTime now = LocalDateTime.now();
        LocalDateTime windowStart = now.minusHours(24);

        try {
            List<Long> readyIds = bookingRepository.findEligibleBookingIdsReadyToComplete(
                    COMPLETABLE_STATUSES, windowStart, now);
            for (Long bookingId : readyIds) {
                try {
                    invitationService.completeBookingIfEnded(bookingId, now);
                } catch (Exception ex) {
                    log.warn("Failed to auto-complete bookingId={}: {}", bookingId, ex.getMessage());
                }
            }
        } catch (Exception ex) {
            log.error("Error scanning CONFIRMED/CHECKED_IN bookings for completion: {}", ex.getMessage());
        }

        try {
            List<Long> completedIds = bookingRepository.findRecentCompletedBookingIdsForFeedback(
                    BookingStatus.COMPLETED, windowStart);
            for (Long bookingId : completedIds) {
                try {
                    invitationService.sendInvitationIfEligible(bookingId);
                } catch (Exception ex) {
                    log.warn("Failed to dispatch feedback email for bookingId={}: {}", bookingId, ex.getMessage());
                }
            }
        } catch (Exception ex) {
            log.error("Error scanning COMPLETED bookings for feedback invitation: {}", ex.getMessage());
        }
    }
}
