
USE obsidian_db;

-- TABLE 11: REQUEST_APPROVALS

CREATE TABLE request_approvals (

    approval_id INT AUTO_INCREMENT PRIMARY KEY,

    request_id INT NOT NULL,

    approver_id INT NOT NULL,

    approval_status ENUM(
        'APPROVED',
        'REJECTED'
    ) NOT NULL,

    comments TEXT,

    reviewed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_approvals_request
        FOREIGN KEY (request_id)
        REFERENCES access_requests(request_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE,

    CONSTRAINT fk_approvals_approver
        FOREIGN KEY (approver_id)
        REFERENCES users(user_id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE

) ENGINE=InnoDB;
