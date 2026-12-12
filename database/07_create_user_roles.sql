
USE obsidian_db;

-- TABLE 5: USER_ROLES

CREATE TABLE user_roles (
    user_role_id INT AUTO_INCREMENT PRIMARY KEY,

    user_id INT NOT NULL,
    role_id INT NOT NULL,

    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    assigned_by INT,

    CONSTRAINT fk_user_roles_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_user_roles_role
        FOREIGN KEY (role_id)
        REFERENCES roles(role_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_user_roles_assigned_by
        FOREIGN KEY (assigned_by)
        REFERENCES users(user_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT uq_user_role
        UNIQUE (user_id, role_id)

) ENGINE=InnoDB;

SHOW TABLES;