USE obsidian_db;

CREATE TABLE access_reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT NOT NULL,
    reviewer_id INT NOT NULL,
    review_status ENUM(
        'PENDING',
        'APPROVED',
        'REVOKE_REQUIRED'
    ) DEFAULT 'PENDING',
    review_comments TEXT,
    review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    next_review_date TIMESTAMP NULL,

    CONSTRAINT fk_access_reviews_account
        FOREIGN KEY (account_id)
        REFERENCES database_accounts(account_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_access_reviews_reviewer
        FOREIGN KEY (reviewer_id)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
) ENGINE=InnoDB;