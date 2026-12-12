
USE obsidian_db;

-- TABLE 9: ACCOUNT_PERMISSIONS

CREATE TABLE account_permissions (

    account_permission_id INT AUTO_INCREMENT PRIMARY KEY,

    account_id INT NOT NULL,

    permission_type ENUM(
        'SELECT',
        'INSERT',
        'UPDATE',
        'DELETE',
        'CREATE',
        'ALTER',
        'DROP',
        'EXECUTE',
        'ALL'
    ) NOT NULL,

    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    granted_by INT,

    expires_at TIMESTAMP NULL,

    permission_status ENUM(
        'ACTIVE',
        'REVOKED',
        'EXPIRED'
    ) DEFAULT 'ACTIVE',

    CONSTRAINT fk_account_permissions_account
        FOREIGN KEY (account_id)
        REFERENCES database_accounts(account_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_account_permissions_granted_by
        FOREIGN KEY (granted_by)
        REFERENCES users(user_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT uq_account_permission
        UNIQUE (account_id, permission_type)

) ENGINE=InnoDB;

SHOW TABLES;

DESCRIBE account_permissions;