-- Existing documents are left unchanged and inspected lazily only while an applicant edits/submits.
ALTER TABLE organizer_document ADD COLUMN identity_holder_name VARCHAR(100) NULL;
