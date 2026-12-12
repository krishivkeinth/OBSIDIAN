
USE obsidian_db;

-- TABLE 3: ROLES

CREATE TABLE roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,

    role_name VARCHAR(50) NOT NULL UNIQUE,

    description VARCHAR(255),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

) ENGINE=InnoDB;


-- =========================================
-- INSERT DEFAULT ROLES
-- =========================================

INSERT INTO roles (role_name, description)
VALUES
('SUPER_ADMIN', 'Full platform administration'),
('SECURITY_ADMIN', 'Manages security and access governance'),
('DATABASE_ADMIN', 'Manages database assets and accounts'),
('APPROVER', 'Reviews and approves access requests'),
('DEVELOPER', 'Requests and uses approved database access'),
('AUDITOR', 'Reviews audit records and compliance activities');

SELECT * FROM roles;
