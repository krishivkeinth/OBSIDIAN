USE obsidian_db;

CREATE TABLE notifications (
    notification_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    notification_title VARCHAR(150) NOT NULL,
    notification_message TEXT NOT NULL,
    notification_type ENUM(
        'ACCESS_REQUEST',
        'APPROVAL',
        'REJECTION',
        'ACCESS_EXPIRY',
        'SECURITY_ALERT',
        'GENERAL'
    ) DEFAULT 'GENERAL',
    is_read BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    read_at TIMESTAMP NULL,

    CONSTRAINT fk_notifications_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
) ENGINE=InnoDB;