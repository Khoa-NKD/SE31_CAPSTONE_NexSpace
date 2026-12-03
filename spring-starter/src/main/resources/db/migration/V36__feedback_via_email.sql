-- Feedback qua Gmail: nâng cấp rating trong customer_review hỗ trợ số thập phân 0.0–5.0

ALTER TABLE customer_review
    DROP CHECK ck_customer_review_rating;

ALTER TABLE customer_review
    MODIFY COLUMN rating DECIMAL(3, 1) NOT NULL;

ALTER TABLE customer_review
    ADD CONSTRAINT ck_customer_review_rating CHECK (rating >= 0.0 AND rating <= 5.0);
