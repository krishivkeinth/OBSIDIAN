USE obsidian_db;

CREATE TABLE risk_findings (
    finding_id INT AUTO_INCREMENT PRIMARY KEY,
    account_id INT,
    user_id INT,
    finding_type ENUM(
        'EXCESSIVE_PRIVILEGE',
        'DORMANT_ACCOUNT',
        'EXPIRED_ACCESS',
        'PRIVILEGE_CONFLICT',
        'ROLE_ACCUMULATION',
        'UNREVIEWED_ACCESS'
    ) NOT NULL,
    severity ENUM('LOW','MEDIUM','HIGH','CRITICAL') DEFAULT 'MEDIUM',
    finding_description TEXT NOT NULL,
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    finding_status ENUM('OPEN','RESOLVED','ACCEPTED') DEFAULT 'OPEN',
    resolved_at TIMESTAMP NULL,
    CONSTRAINT fk_findings_account
        FOREIGN KEY (account_id)
        REFERENCES database_accounts(account_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,
    CONSTRAINT fk_findings_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE
) ENGINE=InnoDB;