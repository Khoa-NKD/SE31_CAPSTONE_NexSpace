package base.api.feature.booking.repository;

import base.api.shared.entity.booking.BookingModel;
import base.api.shared.enums.BookingStatus;
import jakarta.persistence.LockModeType;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Lock;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.math.BigDecimal;
import java.time.LocalDateTime;
import java.util.Collection;
import java.util.List;
import java.util.Optional;
import java.util.Set;

@Repository
public interface IBookingRepository extends JpaRepository<BookingModel, Long> {
    /** Cash received in VND, including receipts on subsequently cancelled bookings. */
    @Query("""
            SELECT COALESCE(SUM(p.receivedAmount), 0) FROM PaymentTransactionModel p
            WHERE p.status = base.api.shared.enums.PaymentStatus.SUCCESS
              AND p.paidAt IS NOT NULL AND p.receivedAmount >= 0
              AND p.booking.workspace.organizer.id = :organizerId
            """)
    java.math.BigDecimal sumReceivedPayments(@Param("organizerId") Long organizerId);
    long countByWorkspaceOrganizerIdAndStatusInAndEndTimeAfter(
            Long organizerId, Collection<BookingStatus> statuses, LocalDateTime now);

    Optional<BookingModel> findByBookingCode(String bookingCode);

    Optional<BookingModel> findByBookingCodeAndCustomerId(String bookingCode, Long customerId);

    Page<BookingModel> findByCustomerIdOrderByCreatedAtDesc(Long customerId, Pageable pageable);

    Page<BookingModel> findByCustomerIdAndStatusOrderByCreatedAtDesc(Long customerId, BookingStatus status, Pageable pageable);

    @Lock(LockModeType.PESSIMISTIC_WRITE)
    @Query("SELECT b FROM BookingModel b WHERE b.id = :id")
    Optional<BookingModel> findByIdForUpdate(@Param("id") Long id);

    Page<BookingModel> findByCustomerId(Long customerId, Pageable pageable);

    @Query(value = """
            SELECT b FROM BookingModel b
            LEFT JOIN FETCH b.workspace
            LEFT JOIN FETCH b.resource
            WHERE b.customer.id = :customerId
              AND (:status IS NULL OR b.status = :status)
            """,
            countQuery = """
            SELECT COUNT(b) FROM BookingModel b
            WHERE b.customer.id = :customerId
              AND (:status IS NULL OR b.status = :status)
            """)
    Page<BookingModel> findCustomerBookingsWithDetails(
            @Param("customerId") Long customerId,
            @Param("status") BookingStatus status,
            Pageable pageable
    );

    List<BookingModel> findByCustomerIdAndStatus(Long customerId, BookingStatus status);

    @Query(value = """
            SELECT b FROM BookingModel b
            LEFT JOIN FETCH b.customer
            LEFT JOIN FETCH b.workspace
            LEFT JOIN FETCH b.resource
            WHERE (:status IS NULL OR b.status = :status)
              AND (:search IS NULL OR LOWER(b.bookingCode) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.firstName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.lastName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.email) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.workspace.name) LIKE LOWER(CONCAT('%', :search, '%')))
            """,
            countQuery = """
            SELECT COUNT(b) FROM BookingModel b
            WHERE (:status IS NULL OR b.status = :status)
              AND (:search IS NULL OR LOWER(b.bookingCode) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.firstName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.lastName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.email) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.workspace.name) LIKE LOWER(CONCAT('%', :search, '%')))
            """)
    Page<BookingModel> findAdminBookings(
            @Param("status") BookingStatus status,
            @Param("search") String search,
            Pageable pageable
    );

    @Query(value = """
            SELECT b FROM BookingModel b
            LEFT JOIN FETCH b.customer
            LEFT JOIN FETCH b.workspace
            LEFT JOIN FETCH b.resource
            WHERE b.workspace.organizer.id = :organizerId
              AND (:status IS NULL OR b.status = :status)
              AND (:search IS NULL OR LOWER(b.bookingCode) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.firstName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.lastName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.email) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.resource.name) LIKE LOWER(CONCAT('%', :search, '%')))
            """,
            countQuery = """
            SELECT COUNT(b) FROM BookingModel b
            WHERE b.workspace.organizer.id = :organizerId
              AND (:status IS NULL OR b.status = :status)
              AND (:search IS NULL OR LOWER(b.bookingCode) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.firstName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.lastName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.email) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.resource.name) LIKE LOWER(CONCAT('%', :search, '%')))
            """)
    Page<BookingModel> findOrganizerBookings(
            @Param("organizerId") Long organizerId,
            @Param("status") BookingStatus status,
            @Param("search") String search,
            Pageable pageable
    );

    long countByStatus(BookingStatus status);

    long countByWorkspaceOrganizerIdAndStatus(Long organizerId, BookingStatus status);

    long countByWorkspaceOrganizerId(Long organizerId);

    Page<BookingModel> findByWorkspaceId(Long workspaceId, Pageable pageable);

    long countByWorkspaceId(Long workspaceId);

    @Query("""
            SELECT b.workspace.id, COUNT(b.id)
            FROM BookingModel b
            WHERE b.workspace.id IN :workspaceIds
            GROUP BY b.workspace.id
            """)
    List<Object[]> countBookingsByWorkspaceIds(@Param("workspaceIds") Collection<Long> workspaceIds);

    @Query("""
            SELECT b FROM BookingModel b
            WHERE b.workspace.organizer.id = :organizerId
              AND (:workspaceId IS NULL OR b.workspace.id = :workspaceId)
              AND (:status IS NULL OR b.status = :status)
              AND (b.startTime >= COALESCE(:startTimeFrom, b.startTime))
              AND (b.startTime <= COALESCE(:startTimeTo, b.startTime))
              AND (:search IS NULL OR LOWER(b.bookingCode) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.email) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.firstName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.lastName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.resource.label) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.resource.name) LIKE LOWER(CONCAT('%', :search, '%')))
            """)
    Page<BookingModel> findOrganizerBookings(
            @Param("organizerId") Long organizerId,
            @Param("workspaceId") Long workspaceId,
            @Param("status") BookingStatus status,
            @Param("startTimeFrom") LocalDateTime startTimeFrom,
            @Param("startTimeTo") LocalDateTime startTimeTo,
            @Param("search") String search,
            Pageable pageable);

    @Query("""
            SELECT b FROM BookingModel b
            WHERE (:workspaceId IS NULL OR b.workspace.id = :workspaceId)
              AND (:status IS NULL OR b.status = :status)
              AND (b.startTime >= COALESCE(:startTimeFrom, b.startTime))
              AND (b.startTime <= COALESCE(:startTimeTo, b.startTime))
              AND (:search IS NULL OR LOWER(b.bookingCode) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.email) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.firstName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.customer.lastName) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.resource.label) LIKE LOWER(CONCAT('%', :search, '%'))
                   OR LOWER(b.resource.name) LIKE LOWER(CONCAT('%', :search, '%')))
            """)
    Page<BookingModel> findAllBookingsAdmin(
            @Param("workspaceId") Long workspaceId,
            @Param("status") BookingStatus status,
            @Param("startTimeFrom") LocalDateTime startTimeFrom,
            @Param("startTimeTo") LocalDateTime startTimeTo,
            @Param("search") String search,
            Pageable pageable);

    @Query("""
            SELECT b FROM BookingModel b
            JOIN FETCH b.workspace w
            JOIN FETCH b.customer c
            JOIN FETCH b.resource r
            WHERE w.organizer.id = :organizerId
              AND (:workspaceId IS NULL OR w.id = :workspaceId)
              AND (:status IS NULL OR b.status = :status)
              AND (:startTimeFrom IS NULL OR b.endTime > :startTimeFrom)
              AND (b.startTime <= COALESCE(:startTimeTo, b.startTime))
            ORDER BY b.startTime ASC
            """)
    List<BookingModel> findOrganizerCalendarBookings(
            @Param("organizerId") Long organizerId,
            @Param("workspaceId") Long workspaceId,
            @Param("status") BookingStatus status,
            @Param("startTimeFrom") LocalDateTime startTimeFrom,
            @Param("startTimeTo") LocalDateTime startTimeTo);

    @Query("""
            SELECT b FROM BookingModel b
            JOIN FETCH b.workspace w
            JOIN FETCH b.customer c
            JOIN FETCH b.resource r
            WHERE (:workspaceId IS NULL OR w.id = :workspaceId)
              AND (:status IS NULL OR b.status = :status)
              AND (:startTimeFrom IS NULL OR b.endTime > :startTimeFrom)
              AND (b.startTime <= COALESCE(:startTimeTo, b.startTime))
            ORDER BY b.startTime ASC
            """)
    List<BookingModel> findAllCalendarBookingsAdmin(
            @Param("workspaceId") Long workspaceId,
            @Param("status") BookingStatus status,
            @Param("startTimeFrom") LocalDateTime startTimeFrom,
            @Param("startTimeTo") LocalDateTime startTimeTo);

    List<BookingModel> findByStatusAndHoldExpiresAtBefore(BookingStatus status, LocalDateTime now);

    @org.springframework.data.jpa.repository.Lock(jakarta.persistence.LockModeType.PESSIMISTIC_WRITE)
    @Query("""
            SELECT b FROM BookingModel b
            WHERE b.resource.id = :resourceId
              AND b.status IN :activeStatuses
              AND (b.status != base.api.shared.enums.BookingStatus.PENDING_PAYMENT OR b.holdExpiresAt IS NULL OR b.holdExpiresAt > :now)
              AND b.startTime < :endTime
              AND b.endTime > :startTime
            """)
    List<BookingModel> findConflictingBookingsWithHold(
            @Param("resourceId") Long resourceId,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime,
            @Param("activeStatuses") List<BookingStatus> activeStatuses,
            @Param("now") LocalDateTime now);

    @Query("""
            SELECT b FROM BookingModel b
            WHERE b.resource.id = :resourceId
              AND b.status IN :activeStatuses
              AND b.startTime < :endTime
              AND b.endTime > :startTime
            """)
    List<BookingModel> findConflictingBookings(
            @Param("resourceId") Long resourceId,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime,
            @Param("activeStatuses") List<BookingStatus> activeStatuses);

    boolean existsByBookingCode(String bookingCode);

    @Query("SELECT b FROM BookingModel b WHERE b.status = :status AND b.holdExpiresAt < :now")
    List<BookingModel> findExpiredHoldBookings(
            @Param("status") BookingStatus status,
            @Param("now") LocalDateTime now
    );

    @Query("""
            SELECT b FROM BookingModel b
            WHERE b.resource.id IN :resourceIds
              AND (
                  b.status IN :confirmedStatuses
                  OR (b.status = :pendingPaymentStatus AND b.holdExpiresAt > :now)
              )
              AND b.startTime < :endTime
              AND b.endTime > :startTime
            """)
    List<BookingModel> findOverlappingBookingsByResourceIds(
            @Param("resourceIds") Collection<Long> resourceIds,
            @Param("confirmedStatuses") Collection<BookingStatus> confirmedStatuses,
            @Param("pendingPaymentStatus") BookingStatus pendingPaymentStatus,
            @Param("now") LocalDateTime now,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime
    );

    @org.springframework.data.jpa.repository.Lock(jakarta.persistence.LockModeType.PESSIMISTIC_WRITE)
    @Query("""
            SELECT b FROM BookingModel b
            WHERE b.resource.id IN :resourceIds
              AND (:excludeBookingId IS NULL OR b.id <> :excludeBookingId)
              AND (
                  b.status IN :confirmedStatuses
                  OR (b.status = :pendingPaymentStatus AND (b.holdExpiresAt IS NULL OR b.holdExpiresAt > :now))
              )
              AND b.startTime < :endTime
              AND b.endTime > :startTime
            """)
    List<BookingModel> findOverlappingBookingsForUpdate(
            @Param("resourceIds") Collection<Long> resourceIds,
            @Param("confirmedStatuses") Collection<BookingStatus> confirmedStatuses,
            @Param("pendingPaymentStatus") BookingStatus pendingPaymentStatus,
            @Param("now") LocalDateTime now,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime,
            @Param("excludeBookingId") Long excludeBookingId
    );

    @Query("""
            SELECT CASE WHEN COUNT(b) > 0 THEN TRUE ELSE FALSE END FROM BookingModel b
            WHERE b.resource.id IN :resourceIds
              AND (:excludeBookingId IS NULL OR b.id <> :excludeBookingId)
              AND (
                  b.status IN :confirmedStatuses
                  OR (b.status = :pendingPaymentStatus AND (b.holdExpiresAt IS NULL OR b.holdExpiresAt > :now))
              )
              AND b.startTime < :endTime
              AND b.endTime > :startTime
            """)
    boolean existsOverlappingBooking(
            @Param("resourceIds") Collection<Long> resourceIds,
            @Param("confirmedStatuses") Collection<BookingStatus> confirmedStatuses,
            @Param("pendingPaymentStatus") BookingStatus pendingPaymentStatus,
            @Param("now") LocalDateTime now,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime,
            @Param("excludeBookingId") Long excludeBookingId
    );

    /** Maintenance also protects the live checkout countdown, separately from reserved usage time. */
    @Query("""
            SELECT CASE WHEN COUNT(b) > 0 THEN TRUE ELSE FALSE END FROM BookingModel b
            WHERE b.resource.id IN :resourceIds
              AND b.status IN (base.api.shared.enums.BookingStatus.PENDING_PAYMENT,
                    base.api.shared.enums.BookingStatus.PENDING_APPROVAL)
              AND b.holdExpiresAt > :now
              AND b.holdExpiresAt > :startTime
              AND COALESCE(b.createdAt, :now) < :endTime
            """)
    boolean existsOverlappingActiveHoldWindow(
            @Param("resourceIds") Collection<Long> resourceIds,
            @Param("now") LocalDateTime now,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime);

    @Query("""
            SELECT CASE WHEN COUNT(b) > 0 THEN TRUE ELSE FALSE END FROM BookingModel b
            WHERE b.resource.id = :resourceId
              AND (:excludeBookingId IS NULL OR b.id <> :excludeBookingId)
              AND (
                  b.status IN :confirmedStatuses
                  OR (b.status = :pendingPaymentStatus AND (b.holdExpiresAt IS NULL OR b.holdExpiresAt > :now))
              )
              AND b.startTime < :endTime
              AND b.endTime > :startTime
            """)
    boolean existsOverlappingBooking(
            @Param("resourceId") Long resourceId,
            @Param("confirmedStatuses") Collection<BookingStatus> confirmedStatuses,
            @Param("pendingPaymentStatus") BookingStatus pendingPaymentStatus,
            @Param("now") LocalDateTime now,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime,
            @Param("excludeBookingId") Long excludeBookingId
    );

    default boolean existsOverlappingBooking(
            Long resourceId,
            LocalDateTime startTime,
            LocalDateTime endTime,
            Collection<BookingStatus> confirmedStatuses,
            LocalDateTime now
    ) {
        return existsOverlappingBooking(
                resourceId,
                confirmedStatuses,
                BookingStatus.PENDING_PAYMENT,
                now,
                startTime,
                endTime,
                null
        );
    }

    @Query("""
            SELECT COUNT(b) FROM BookingModel b
            WHERE b.customer.id = :customerId
              AND b.status = base.api.shared.enums.BookingStatus.PENDING_PAYMENT
              AND (b.holdExpiresAt IS NULL OR b.holdExpiresAt > :now)
            """)
    long countActiveHoldsByCustomer(
            @Param("customerId") Long customerId,
            @Param("now") LocalDateTime now
    );

    @Query("""
            SELECT b FROM BookingModel b
            WHERE b.customer.id = :customerId
              AND b.resource.id = :resourceId
              AND b.startTime = :startTime
              AND b.endTime = :endTime
              AND b.status = base.api.shared.enums.BookingStatus.PENDING_PAYMENT
              AND (b.holdExpiresAt IS NULL OR b.holdExpiresAt > :now)
            """)
    Optional<BookingModel> findActiveHoldByCustomerAndResource(
            @Param("customerId") Long customerId,
            @Param("resourceId") Long resourceId,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime,
            @Param("now") LocalDateTime now
    );

    long countByCreatedAtAfter(LocalDateTime since);

    long countByStatusInAndCreatedAtAfter(Collection<BookingStatus> statuses, LocalDateTime since);

    List<BookingModel> findByCreatedAtAfterOrderByCreatedAtAsc(LocalDateTime since);

    @Query("""
            SELECT b.workspace.id, COUNT(b.id), COALESCE(SUM(b.finalPrice), 0)
            FROM BookingModel b
            WHERE b.status IN :statuses
            GROUP BY b.workspace.id
            ORDER BY SUM(b.finalPrice) DESC
            """)
    List<Object[]> findTopWorkspacesByRevenue(@Param("statuses") Collection<BookingStatus> statuses);

    @Query("""
            SELECT COALESCE(SUM(b.platformFeeAmount), 0)
            FROM BookingModel b
            WHERE b.status IN :statuses AND b.createdAt >= :since
            """)
    BigDecimal sumPlatformFeeByStatusInAndCreatedAtAfter(
            @Param("statuses") Collection<BookingStatus> statuses,
            @Param("since") LocalDateTime since);

    @Query("""
            SELECT COALESCE(SUM(b.finalPrice), 0)
            FROM BookingModel b
            WHERE b.status IN :statuses AND b.createdAt >= :since
            """)
    BigDecimal sumFinalPriceByStatusInAndCreatedAtAfter(
            @Param("statuses") Collection<BookingStatus> statuses,
            @Param("since") LocalDateTime since);

    @Query("""
            SELECT CASE WHEN COUNT(b) > 0 THEN true ELSE false END
            FROM BookingModel b
            WHERE b.customer.id = :customerId
              AND b.resource.id = :resourceId
              AND b.status IN (base.api.shared.enums.BookingStatus.CANCELLED, base.api.shared.enums.BookingStatus.EXPIRED)
              AND COALESCE(b.cancelledAt, b.updatedAt, b.createdAt) >= :since
            """)
    boolean existsRecentReleasedOrExpiredHold(
            @Param("customerId") Long customerId,
            @Param("resourceId") Long resourceId,
            @Param("since") LocalDateTime since
    );

    @Query("""
            SELECT b FROM BookingModel b
            WHERE b.customer.id = :customerId
              AND b.status IN (base.api.shared.enums.BookingStatus.CANCELLED, base.api.shared.enums.BookingStatus.EXPIRED)
              AND COALESCE(b.cancelledAt, b.updatedAt, b.createdAt) >= :since
            ORDER BY COALESCE(b.cancelledAt, b.updatedAt, b.createdAt) DESC
            """)
    List<BookingModel> findRecentUnpaidHolds(
            @Param("customerId") Long customerId,
            @Param("since") LocalDateTime since
    );

    @Query("""
            SELECT MAX(COALESCE(b.updatedAt, b.createdAt)) FROM BookingModel b
            WHERE b.customer.id = :customerId
              AND b.status IN (base.api.shared.enums.BookingStatus.CONFIRMED, base.api.shared.enums.BookingStatus.CHECKED_IN, base.api.shared.enums.BookingStatus.COMPLETED)
            """)
    Optional<LocalDateTime> findLatestSuccessfulBookingCreatedAt(@Param("customerId") Long customerId);

    @Query("""
            SELECT b FROM BookingModel b
            JOIN FETCH b.customer
            JOIN FETCH b.workspace
            LEFT JOIN FETCH b.resource
            WHERE b.status = base.api.shared.enums.BookingStatus.CONFIRMED
              AND b.startTime BETWEEN :windowStart AND :windowEnd
            """)
    List<BookingModel> findUpcomingConfirmedBookings(
            @Param("windowStart") LocalDateTime windowStart,
            @Param("windowEnd") LocalDateTime windowEnd);

    @Query("""
            SELECT b FROM BookingModel b
            JOIN FETCH b.workspace w
            JOIN FETCH w.organizer
            WHERE w.organizer.id = :organizerId
              AND b.status IN :statuses
            """)
    List<BookingModel> findConfirmedBookingsByOrganizerId(
            @Param("organizerId") Long organizerId,
            @Param("statuses") Collection<BookingStatus> statuses);

    @Query("""
            SELECT DISTINCT b.resource.id
            FROM BookingModel b
            WHERE b.startTime < :endTime
              AND b.endTime > :startTime
              AND b.resource IS NOT NULL
              AND (
                  b.status IN (:activeStatuses)
                  OR (b.status = :pendingStatus AND b.holdExpiresAt > :now)
              )
            """)
    Set<Long> findOccupiedResourceIds(
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime,
            @Param("now") LocalDateTime now,
            @Param("activeStatuses") Collection<BookingStatus> activeStatuses,
            @Param("pendingStatus") BookingStatus pendingStatus);

    @org.springframework.data.jpa.repository.Query("""
            select distinct r.id from BookableResourceModel r
            where r.floorPlan.workspace.id in :workspaceIds and exists (
              select b.id from BookingModel b
              where (b.resource = r or b.resource.parentRoom = r or b.resource = r.parentRoom)
                and b.startTime < :endTime and b.endTime > :startTime
                and (b.status in (base.api.shared.enums.BookingStatus.CONFIRMED, base.api.shared.enums.BookingStatus.CHECKED_IN)
                  or (b.status in (base.api.shared.enums.BookingStatus.PENDING_PAYMENT, base.api.shared.enums.BookingStatus.PENDING_APPROVAL)
                    and (b.holdExpiresAt is null or b.holdExpiresAt > :now))))
            """)
    Set<Long> findSearchOccupiedResourceIds(
            @Param("workspaceIds") Collection<Long> workspaceIds,
            @Param("startTime") LocalDateTime startTime,
            @Param("endTime") LocalDateTime endTime,
            @Param("now") LocalDateTime now);

    default Set<Long> findOccupiedResourceIds(
            LocalDateTime startTime,
            LocalDateTime endTime,
            LocalDateTime now) {
        return findOccupiedResourceIds(
                startTime, endTime, now,
                List.of(BookingStatus.CONFIRMED, BookingStatus.CHECKED_IN),
                BookingStatus.PENDING_PAYMENT);
    }

    @org.springframework.data.jpa.repository.Query("""
            SELECT b.id FROM BookingModel b
            WHERE b.status IN :eligibleStatuses
              AND b.endTime >= :windowStart
              AND b.endTime <= :now
            ORDER BY b.endTime ASC
            """)
    List<Long> findEligibleBookingIdsReadyToComplete(
            @Param("eligibleStatuses") Collection<BookingStatus> eligibleStatuses,
            @Param("windowStart") LocalDateTime windowStart,
            @Param("now") LocalDateTime now);

    @org.springframework.data.jpa.repository.Query("""
            SELECT b.id FROM BookingModel b
            WHERE b.status = :completedStatus
              AND (b.endTime >= :windowStart OR b.updatedAt >= :windowStart OR b.createdAt >= :windowStart)
            ORDER BY b.id DESC
            """)
    List<Long> findRecentCompletedBookingIdsForFeedback(
            @Param("completedStatus") BookingStatus completedStatus,
            @Param("windowStart") LocalDateTime windowStart);
}
