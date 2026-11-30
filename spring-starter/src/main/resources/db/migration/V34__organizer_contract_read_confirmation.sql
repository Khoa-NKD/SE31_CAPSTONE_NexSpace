-- Reading acknowledgement is separate from the immutable PDF and signature evidence.
ALTER TABLE organizer_contract
    ADD COLUMN read_confirmed_by BIGINT NULL,
    ADD COLUMN read_confirmed_at DATETIME(6) NULL,
    ADD COLUMN read_confirmed_hash VARCHAR(64) NULL;
