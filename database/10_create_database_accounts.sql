
USE obsidian_db;

-- TABLE 8: DATABASE_ACCOUNTS

CREATE TABLE database_accounts (

    account_id INT AUTO_INCREMENT PRIMARY KEY,

    asset_id INT NOT NULL,

    account_name VARCHAR(100) NOT NULL,

    account_type ENUM(
        'ADMIN',
        'DEVELOPER',
        'SERVICE',
        'READ_ONLY',
        'OTHER'
    ) DEFAULT 'OTHER',

    account_status ENUM(
        'ACTIVE',
        'INACTIVE',
        'LOCKED',
        'EXPIRED'
    ) DEFAULT 'ACTIVE',

    account_owner INT,

    last_activity TIMESTAMP NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_accounts_asset
        FOREIGN KEY (asset_id)
        REFERENCES database_assets(asset_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_accounts_owner
        FOREIGN KEY (account_owner)
        REFERENCES users(user_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT uq_asset_account
        UNIQUE (asset_id, account_name)

) ENGINE=InnoDB;

SHOW TABLES;

DESCRIBE database_accounts;