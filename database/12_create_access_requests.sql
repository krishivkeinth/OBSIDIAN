
USE obsidian_db;

-- TABLE 10: ACCESS_REQUESTS

CREATE TABLE access_requests (

    request_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,
    asset_id INT NOT NULL,
    account_id INT,

    requested_permission VARCHAR(100) NOT NULL,

    request_reason TEXT NOT NULL,

    request_status ENUM(
        'PENDING',
        'APPROVED',
        'REJECTED',
        'CANCELLED',
        'EXPIRED'
    ) DEFAULT 'PENDING',

    requested_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    required_until TIMESTAMP NULL,

    reviewed_at TIMESTAMP NULL,

    CONSTRAINT fk_requests_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_requests_asset
        FOREIGN KEY (asset_id)
        REFERENCES database_assets(asset_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_requests_account
        FOREIGN KEY (account_id)
        REFERENCES database_accounts(account_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE

) ENGINE=InnoDB;
