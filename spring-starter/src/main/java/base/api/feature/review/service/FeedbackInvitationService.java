package base.api.feature.review.service;

import base.api.feature.booking.repository.IBookingRepository;
import base.api.feature.notification.repository.IUserNotificationRepository;
import base.api.feature.review.event.BookingCompletedEvent;
import base.api.feature.review.repository.ICustomerReviewRepository;
import base.api.shared.config.EmailService;
import base.api.shared.entity.booking.BookingModel;
import base.api.shared.entity.review.UserNotificationModel;
import base.api.shared.enums.BookingStatus;
import base.api.shared.enums.DeliveryStatus;
import base.api.shared.enums.NotificationType;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Propagation;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.transaction.event.TransactionPhase;
import org.springframework.transaction.event.TransactionalEventListener;
import org.springframework.web.util.HtmlUtils;

import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

/**
 * Lắng nghe BookingCompletedEvent sau khi transaction Booking commit để gửi Gmail mời feedback.
 * Tái sử dụng bảng user_notification (chống gửi trùng) và customer_review (chống đánh giá trùng).
 */
@Service
@RequiredArgsConstructor
@Slf4j
public class FeedbackInvitationService {

    public static final String RELATED_ENTITY_TYPE = "BOOKING_FEEDBACK_INVITE";
    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("dd/MM/yyyy HH:mm");

    private final IBookingRepository bookingRepository;
    private final IUserNotificationRepository notificationRepository;
    private final ICustomerReviewRepository customerReviewRepository;
    private final FeedbackTokenService feedbackTokenService;
    private final EmailService emailService;

    @Value("${app.feedback.enabled:false}")
    private boolean feedbackEnabled;

    @Value("${app.feedback.email-dispatch-enabled:false}")
    private boolean emailDispatchEnabled;

    @Value("${app.feedback.token-ttl-days:30}")
    private long tokenTtlDays;

    @Value("${app.client-url:http://localhost:3000}")
    private String clientUrl;

    @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
    @Transactional(propagation = Propagation.REQUIRES_NEW)
    public void onBookingCompleted(BookingCompletedEvent event) {
        if (!feedbackEnabled || !emailDispatchEnabled || event == null || event.bookingId() == null) {
            return;
        }
        try {
            sendInvitationIfEligible(event.bookingId());
        } catch (Exception ex) {
            log.error("Failed to dispatch feedback email for bookingId={}: {}", event.bookingId(), ex.getMessage());
        }
    }

    @Transactional
    public boolean completeBookingIfEnded(Long bookingId, LocalDateTime now) {
        if (!feedbackEnabled) {
            return false;
        }
        BookingModel booking = bookingRepository.findByIdForUpdate(bookingId).orElse(null);
        if (booking == null || (booking.getStatus() != BookingStatus.CONFIRMED
                && booking.getStatus() != BookingStatus.CHECKED_IN)) {
            return false;
        }
        if (booking.getEndTime() == null || booking.getEndTime().isAfter(now)) {
            return false;
        }
        booking.setStatus(BookingStatus.COMPLETED);
        if (booking.getCheckedOutAt() == null) {
            booking.setCheckedOutAt(now);
        }
        bookingRepository.saveAndFlush(booking);
        return true;
    }

    @Transactional
    public boolean sendInvitationIfEligible(Long bookingId) {
        if (!feedbackEnabled || !emailDispatchEnabled) {
            return false;
        }

        BookingModel booking = bookingRepository.findById(bookingId).orElse(null);
        if (booking == null || booking.getStatus() != BookingStatus.COMPLETED) {
            return false;
        }
        if (booking.getCustomer() == null || booking.getCustomer().getEmail() == null
                || booking.getCustomer().getEmail().isBlank()) {
            return false;
        }

        Long customerId = booking.getCustomer().getId();
        if (customerReviewRepository.findByBookingId(bookingId).isPresent()
                || notificationRepository.existsByUserIdAndRelatedEntityTypeAndRelatedEntityId(
                        customerId, RELATED_ENTITY_TYPE, bookingId)) {
            return false;
        }

        String token = feedbackTokenService.generateToken(bookingId, tokenTtlDays);
        String feedbackUrl = buildFeedbackUrl(token);
        String workspaceName = booking.getWorkspace() != null ? booking.getWorkspace().getName() : "NexSpace";
        String customerName = resolveCustomerName(booking);
        String subject = "[NexSpace] Đánh giá trải nghiệm của bạn tại " + workspaceName;
        String htmlBody = buildFixedFeedbackEmailHtml(customerName, workspaceName, booking, feedbackUrl);

        UserNotificationModel notification = new UserNotificationModel();
        notification.setUser(booking.getCustomer());
        notification.setType(NotificationType.BOOKING);
        notification.setTitle("Mời đánh giá trải nghiệm tại " + workspaceName);
        notification.setContent("Đơn đặt chỗ " + booking.getBookingCode()
                + " đã hoàn tất. Vui lòng kiểm tra Gmail để gửi nhận xét và đánh giá 5 tiêu chí.");
        notification.setRelatedEntityType(RELATED_ENTITY_TYPE);
        notification.setRelatedEntityId(bookingId);
        notification.setRead(false);
        notification.setEmailStatus(DeliveryStatus.SENT);
        notificationRepository.save(notification);

        emailService.sendHtmlEmail(booking.getCustomer().getEmail(), subject, htmlBody);
        return true;
    }

    private String buildFeedbackUrl(String token) {
        String base = clientUrl != null && clientUrl.endsWith("/")
                ? clientUrl.substring(0, clientUrl.length() - 1)
                : (clientUrl != null ? clientUrl : "http://localhost:3000");
        return base + "/feedback?t=" + token;
    }

    private static String resolveCustomerName(BookingModel booking) {
        var c = booking.getCustomer();
        String first = c.getFirstName() != null ? c.getFirstName().trim() : "";
        String last = c.getLastName() != null ? c.getLastName().trim() : "";
        String full = (first + " " + last).trim();
        return full.isEmpty() ? "Quý khách" : full;
    }

    public static String buildFixedFeedbackEmailHtml(
            String customerName, String workspaceName, BookingModel booking, String feedbackUrl) {
        String safeCustomer = HtmlUtils.htmlEscape(customerName);
        String safeWorkspace = HtmlUtils.htmlEscape(workspaceName);
        String safeCode = HtmlUtils.htmlEscape(booking.getBookingCode() != null ? booking.getBookingCode() : "");
        String safeResource = booking.getResource() != null && booking.getResource().getName() != null
                ? HtmlUtils.htmlEscape(booking.getResource().getName())
                : "Không gian làm việc";
        String safeTime = booking.getStartTime() != null
                ? booking.getStartTime().format(DATE_FORMATTER)
                : "";
        String safeUrl = HtmlUtils.htmlEscape(feedbackUrl);

        return """
                <!DOCTYPE html>
                <html lang="vi">
                <head><meta charset="UTF-8"><meta name="viewport" content="width=device-width,initial-scale=1.0"></head>
                <body style="margin:0;padding:0;background-color:#f8fafc;font-family:Arial,Helvetica,sans-serif;color:#0f172a;">
                  <table role="presentation" width="100%%" cellspacing="0" cellpadding="0" style="padding:24px 12px;">
                    <tr><td align="center">
                      <table role="presentation" width="100%%" style="max-width:600px;background:#ffffff;border:1px solid #e2e8f0;border-radius:12px;overflow:hidden;">
                        <tr>
                          <td style="background:#4f46e5;padding:20px 24px;color:#ffffff;">
                            <div style="font-size:12px;font-weight:700;letter-spacing:0.5px;text-transform:uppercase;opacity:0.9;">NexSpace Feedback</div>
                            <h1 style="margin:6px 0 0;font-size:20px;line-height:1.3;">Hãy đánh giá trải nghiệm của bạn tại %s</h1>
                          </td>
                        </tr>
                        <tr>
                          <td style="padding:24px;">
                            <p style="margin:0 0 12px;font-size:14px;line-height:1.6;">Xin chào <strong>%s</strong>,</p>
                            <p style="margin:0 0 16px;font-size:14px;line-height:1.6;color:#334155;">
                              Cảm ơn bạn đã sử dụng dịch vụ tại <strong>%s</strong>. Vui lòng hoàn tất biểu mẫu đánh giá bên dưới (chỉ mất 30 giây, không cần đăng nhập lại):
                            </p>
                            <div style="background:#f1f5f9;border:1px solid #e2e8f0;border-radius:8px;padding:12px 16px;margin-bottom:20px;font-size:13px;color:#334155;">
                              <div><strong>Mã đặt chỗ:</strong> %s</div>
                              <div><strong>Vị trí:</strong> %s</div>
                              <div><strong>Thời gian:</strong> %s</div>
                            </div>
                            <div style="border:1px solid #cbd5e1;border-radius:10px;padding:16px;margin-bottom:20px;">
                              <div style="font-size:13px;font-weight:700;margin-bottom:8px;">Nội dung biểu mẫu đánh giá:</div>
                              <ul style="margin:0;padding-left:18px;font-size:13px;line-height:1.7;color:#475569;">
                                <li>Lời nhận xét của bạn về không gian làm việc</li>
                                <li>Chấm điểm 5 tiêu chí (0.0 – 5.0 sao): Thái độ nhân viên, Cơ sở hạ tầng &amp; thiết bị, Mức độ yên tĩnh, Mức độ sạch sẽ, Không gian &amp; sự thoải mái</li>
                              </ul>
                            </div>
                            <div style="text-align:center;margin:24px 0;">
                              <a href="%s" style="display:inline-block;background:#4f46e5;color:#ffffff;text-decoration:none;font-weight:700;font-size:15px;padding:14px 28px;border-radius:8px;">
                                Mở biểu mẫu đánh giá ngay
                              </a>
                            </div>
                            <p style="margin:0;font-size:12px;color:#64748b;line-height:1.5;">
                              Liên kết này có hiệu lực trong 30 ngày và chỉ sử dụng được một lần cho đơn đặt chỗ trên.
                            </p>
                          </td>
                        </tr>
                      </table>
                    </td></tr>
                  </table>
                </body>
                </html>
                """.formatted(safeWorkspace, safeCustomer, safeWorkspace, safeCode, safeResource, safeTime, safeUrl);
    }
}
