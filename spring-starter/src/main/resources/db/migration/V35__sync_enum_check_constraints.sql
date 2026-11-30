-- ==============================================================================
-- Flyway Migration V35: Đồng bộ CHECK constraints cho các trường Enum trong database
-- Đảm bảo khớp toàn bộ giá trị Enum trong Spring Boot:
-- 1. organizer_profile.status: thêm CONTRACT_PENDING (hồ sơ chờ ký hợp đồng)
-- 2. organizer_document.document_type: thêm WORKSPACE_OVERVIEW
-- 3. workspace.status: thêm PENDING, MAINTENANCE, HOLIDAY
-- 4. booking.source: thêm WEB
-- 5. payment_transaction.reconciliation_status: thêm RECONCILED
-- 6. user_notification.type: thêm COMPLAINT
-- ==============================================================================

-- 1. organizer_profile.status (thêm CONTRACT_PENDING)
SET @chk_count_op = (
    SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'organizer_profile' AND CONSTRAINT_NAME = 'organizer_profile_chk_2'
);
SET @sql_op = IF(@chk_count_op > 0, 'ALTER TABLE `organizer_profile` DROP CHECK `organizer_profile_chk_2`', 'SELECT 1');
PREPARE stmt_op FROM @sql_op;
EXECUTE stmt_op;
DEALLOCATE PREPARE stmt_op;

ALTER TABLE `organizer_profile`
    ADD CONSTRAINT `organizer_profile_chk_2`
    CHECK (`status` IN ('DRAFT', 'PENDING_REVIEW', 'CONTRACT_PENDING', 'APPROVED', 'REJECTED', 'REVISION_REQUESTED'));

-- 2. organizer_document.document_type (thêm WORKSPACE_OVERVIEW)
SET @chk_count_od = (
    SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'organizer_document' AND CONSTRAINT_NAME = 'organizer_document_chk_1'
);
SET @sql_od = IF(@chk_count_od > 0, 'ALTER TABLE `organizer_document` DROP CHECK `organizer_document_chk_1`', 'SELECT 1');
PREPARE stmt_od FROM @sql_od;
EXECUTE stmt_od;
DEALLOCATE PREPARE stmt_od;

ALTER TABLE `organizer_document`
    ADD CONSTRAINT `organizer_document_chk_1`
    CHECK (`document_type` IN ('BUSINESS_LICENSE', 'ID_CARD_FRONT', 'ID_CARD_BACK', 'TAX_CERTIFICATE', 'WORKSPACE_OVERVIEW', 'BANK_CERTIFICATE', 'OTHER'));

-- 3. workspace.status (thêm PENDING, MAINTENANCE, HOLIDAY)
SET @chk_count_ws = (
    SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'workspace' AND CONSTRAINT_NAME = 'workspace_chk_3'
);
SET @sql_ws = IF(@chk_count_ws > 0, 'ALTER TABLE `workspace` DROP CHECK `workspace_chk_3`', 'SELECT 1');
PREPARE stmt_ws FROM @sql_ws;
EXECUTE stmt_ws;
DEALLOCATE PREPARE stmt_ws;

ALTER TABLE `workspace`
    ADD CONSTRAINT `workspace_chk_3`
    CHECK (`status` IN ('DRAFT', 'PENDING', 'PENDING_REVIEW', 'REJECTED', 'ACTIVE', 'MAINTENANCE', 'HOLIDAY', 'INACTIVE', 'SUSPENDED', 'ARCHIVED'));

-- 4. booking.source (thêm WEB)
SET @chk_count_bk = (
    SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'booking' AND CONSTRAINT_NAME = 'booking_chk_3'
);
SET @sql_bk = IF(@chk_count_bk > 0, 'ALTER TABLE `booking` DROP CHECK `booking_chk_3`', 'SELECT 1');
PREPARE stmt_bk FROM @sql_bk;
EXECUTE stmt_bk;
DEALLOCATE PREPARE stmt_bk;

ALTER TABLE `booking`
    ADD CONSTRAINT `booking_chk_3`
    CHECK (`source` IN ('SEARCH', 'RECOMMENDATION', 'FAVORITE', 'DIRECT', 'MANUAL', 'WEB'));

-- 5. payment_transaction.reconciliation_status (thêm RECONCILED)
SET @chk_count_pt = (
    SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'payment_transaction' AND CONSTRAINT_NAME = 'payment_transaction_chk_1'
);
SET @sql_pt = IF(@chk_count_pt > 0, 'ALTER TABLE `payment_transaction` DROP CHECK `payment_transaction_chk_1`', 'SELECT 1');
PREPARE stmt_pt FROM @sql_pt;
EXECUTE stmt_pt;
DEALLOCATE PREPARE stmt_pt;

ALTER TABLE `payment_transaction`
    ADD CONSTRAINT `payment_transaction_chk_1`
    CHECK (`reconciliation_status` IN ('UNRECONCILED', 'MATCHED', 'MISMATCH', 'RESOLVED', 'RECONCILED'));

-- 6. user_notification.type (thêm COMPLAINT)
SET @chk_count_un = (
    SELECT COUNT(*) FROM information_schema.TABLE_CONSTRAINTS
    WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'user_notification' AND CONSTRAINT_NAME = 'user_notification_chk_3'
);
SET @sql_un = IF(@chk_count_un > 0, 'ALTER TABLE `user_notification` DROP CHECK `user_notification_chk_3`', 'SELECT 1');
PREPARE stmt_un FROM @sql_un;
EXECUTE stmt_un;
DEALLOCATE PREPARE stmt_un;

ALTER TABLE `user_notification`
    ADD CONSTRAINT `user_notification_chk_3`
    CHECK (`type` IN ('BOOKING', 'PAYMENT', 'REFUND', 'ORGANIZER_APPLICATION', 'WORKSPACE_REVIEW', 'MEMBERSHIP', 'PROMOTION', 'SYSTEM', 'COMPLAINT'));
