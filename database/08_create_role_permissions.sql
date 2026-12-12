
USE obsidian_db;

-- TABLE 6: ROLE_PERMISSIONS

CREATE TABLE role_permissions (
    role_permission_id INT AUTO_INCREMENT PRIMARY KEY,

    role_id INT NOT NULL,
    permission_id INT NOT NULL,

    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_role_permissions_role
        FOREIGN KEY (role_id)
        REFERENCES roles(role_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT fk_role_permissions_permission
        FOREIGN KEY (permission_id)
        REFERENCES permissions(permission_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,

    CONSTRAINT uq_role_permission
        UNIQUE (role_id, permission_id)

) ENGINE=InnoDB;

SHOW TABLES;
