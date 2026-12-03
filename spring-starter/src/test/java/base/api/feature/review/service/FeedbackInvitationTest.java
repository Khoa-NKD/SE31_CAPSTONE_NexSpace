package base.api.feature.review.service;

import base.api.feature.booking.repository.IBookingRepository;
import base.api.feature.notification.repository.IUserNotificationRepository;
import base.api.feature.review.repository.ICustomerReviewRepository;
import base.api.shared.config.EmailService;
import base.api.shared.entity.UserModel;
import base.api.shared.entity.booking.BookingModel;
import base.api.shared.entity.review.UserNotificationModel;
import base.api.shared.entity.workspace.WorkspaceModel;
import base.api.shared.enums.BookingStatus;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.Spy;
import org.mockito.junit.jupiter.MockitoExtension;
import org.springframework.test.util.ReflectionTestUtils;

import java.time.LocalDateTime;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.mockito.ArgumentMatchers.*;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class FeedbackInvitationTest {

    @Mock
    private IBookingRepository bookingRepository;

    @Mock
    private IUserNotificationRepository notificationRepository;

    @Mock
    private ICustomerReviewRepository customerReviewRepository;

    @Mock
    private EmailService emailService;

    @Spy
    private FeedbackTokenService feedbackTokenService = new FeedbackTokenService("unit-test-key");

    @InjectMocks
    private FeedbackInvitationService invitationService;

    private BookingModel completedBooking;

    @BeforeEach
    void setUp() {
        ReflectionTestUtils.setField(invitationService, "feedbackEnabled", true);
        ReflectionTestUtils.setField(invitationService, "emailDispatchEnabled", true);
        ReflectionTestUtils.setField(invitationService, "tokenTtlDays", 30L);
        ReflectionTestUtils.setField(invitationService, "clientUrl", "http://localhost:3000");

        UserModel customer = new UserModel();
        customer.setId(5L);
        customer.setFirstName("An");
        customer.setLastName("<script>alert(1)</script>");
        customer.setEmail("an@example.com");

        WorkspaceModel workspace = new WorkspaceModel();
        workspace.setId(10L);
        workspace.setName("NexSpace <Hub>");

        completedBooking = new BookingModel();
        completedBooking.setId(77L);
        completedBooking.setBookingCode("NX-77");
        completedBooking.setCustomer(customer);
        completedBooking.setWorkspace(workspace);
        completedBooking.setStatus(BookingStatus.COMPLETED);
        completedBooking.setStartTime(LocalDateTime.now().minusHours(2));
    }

    @Test
    @DisplayName("sendInvitationIfEligible: skips non-COMPLETED booking")
    void sendInvitation_skipsNonCompleted() {
        completedBooking.setStatus(BookingStatus.CONFIRMED);
        when(bookingRepository.findById(77L)).thenReturn(Optional.of(completedBooking));

        boolean sent = invitationService.sendInvitationIfEligible(77L);

        assertThat(sent).isFalse();
        verify(emailService, never()).sendHtmlEmail(any(), any(), any());
        verify(notificationRepository, never()).save(any());
    }

    @Test
    @DisplayName("sendInvitationIfEligible: deduplicates when user_notification already exists")
    void sendInvitation_deduplicatesExisting() {
        when(bookingRepository.findById(77L)).thenReturn(Optional.of(completedBooking));
        when(customerReviewRepository.findByBookingId(77L)).thenReturn(Optional.empty());
        when(notificationRepository.existsByUserIdAndRelatedEntityTypeAndRelatedEntityId(
                5L, FeedbackInvitationService.RELATED_ENTITY_TYPE, 77L)).thenReturn(true);

        boolean sent = invitationService.sendInvitationIfEligible(77L);

        assertThat(sent).isFalse();
        verify(emailService, never()).sendHtmlEmail(any(), any(), any());
    }

    @Test
    @DisplayName("sendInvitationIfEligible: saves user_notification and sends XSS-escaped HTML email")
    void sendInvitation_sendsEmailAndSavesNotification() {
        when(bookingRepository.findById(77L)).thenReturn(Optional.of(completedBooking));
        when(customerReviewRepository.findByBookingId(77L)).thenReturn(Optional.empty());
        when(notificationRepository.existsByUserIdAndRelatedEntityTypeAndRelatedEntityId(
                5L, FeedbackInvitationService.RELATED_ENTITY_TYPE, 77L)).thenReturn(false);

        boolean sent = invitationService.sendInvitationIfEligible(77L);

        assertThat(sent).isTrue();
        verify(notificationRepository).save(any(UserNotificationModel.class));
        verify(emailService).sendHtmlEmail(eq("an@example.com"), contains("NexSpace"), anyString());

        String html = FeedbackInvitationService.buildFixedFeedbackEmailHtml(
                "<script>x</script>", "NexSpace <Hub>", completedBooking, "http://localhost:3000/feedback?t=abc");
        assertThat(html).doesNotContain("<script>");
        assertThat(html).contains("&lt;script&gt;x&lt;/script&gt;");
    }
}
