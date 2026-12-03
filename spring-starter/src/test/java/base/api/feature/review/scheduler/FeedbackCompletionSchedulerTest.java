package base.api.feature.review.scheduler;

import base.api.feature.booking.repository.IBookingRepository;
import base.api.feature.review.service.FeedbackInvitationService;
import base.api.shared.enums.BookingStatus;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDateTime;
import java.util.List;

import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class FeedbackCompletionSchedulerTest {

    @Mock
    private IBookingRepository bookingRepository;

    @Mock
    private FeedbackInvitationService invitationService;

    @InjectMocks
    private FeedbackCompletionScheduler scheduler;

    @Test
    @DisplayName("processCompletedBookingsAndSendFeedback: completes CONFIRMED/CHECKED_IN and dispatches for COMPLETED")
    void scheduler_completesConfirmedAndCheckedInAndDispatchesCompleted() {
        List<BookingStatus> expectedStatuses = List.of(BookingStatus.CONFIRMED, BookingStatus.CHECKED_IN);
        when(bookingRepository.findEligibleBookingIdsReadyToComplete(
                eq(expectedStatuses), any(LocalDateTime.class), any(LocalDateTime.class)))
                .thenReturn(List.of(101L));

        when(bookingRepository.findRecentCompletedBookingIdsForFeedback(
                eq(BookingStatus.COMPLETED), any(LocalDateTime.class)))
                .thenReturn(List.of(101L, 102L));

        scheduler.processCompletedBookingsAndSendFeedback();

        verify(invitationService).completeBookingIfEnded(eq(101L), any(LocalDateTime.class));
        verify(invitationService).sendInvitationIfEligible(101L);
        verify(invitationService).sendInvitationIfEligible(102L);
    }

    @Test
    @DisplayName("processCompletedBookingsAndSendFeedback: does nothing when no eligible bookings exist")
    void scheduler_skipsWhenEmpty() {
        List<BookingStatus> expectedStatuses = List.of(BookingStatus.CONFIRMED, BookingStatus.CHECKED_IN);
        when(bookingRepository.findEligibleBookingIdsReadyToComplete(
                eq(expectedStatuses), any(), any())).thenReturn(List.of());
        when(bookingRepository.findRecentCompletedBookingIdsForFeedback(
                eq(BookingStatus.COMPLETED), any())).thenReturn(List.of());

        scheduler.processCompletedBookingsAndSendFeedback();

        verify(invitationService, never()).completeBookingIfEnded(any(), any());
        verify(invitationService, never()).sendInvitationIfEligible(any());
    }
}
