
USE obsidian_db;

-- TABLE 4: PERMISSIONS

CREATE TABLE permissions (
    permission_id INT AUTO_INCREMENT PRIMARY KEY,

    permission_name VARCHAR(100) NOT NULL UNIQUE,

    module VARCHAR(50) NOT NULL,

    description VARCHAR(255),

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

) ENGINE=InnoDB;


-- =========================================
-- INSERT DEFAULT PERMISSIONS
-- =========================================

INSERT INTO permissions
(permission_name, module, description)
VALUES

-- User Management
('USER_VIEW', 'USERS', 'View user information'),
('USER_CREATE', 'USERS', 'Create new users'),
('USER_EDIT', 'USERS', 'Edit user information'),
('USER_DELETE', 'USERS', 'Deactivate user accounts'),

-- Role Management
('ROLE_VIEW', 'ROLES', 'View roles'),
('ROLE_CREATE', 'ROLES', 'Create roles'),
('ROLE_EDIT', 'ROLES', 'Modify roles'),
('ROLE_MANAGE', 'ROLES', 'Manage role assignments'),

-- Permission Management
('PERMISSION_VIEW', 'PERMISSIONS', 'View permissions'),
('PERMISSION_MANAGE', 'PERMISSIONS', 'Manage permissions'),

-- Access Governance
('ACCESS_REQUEST', 'ACCESS', 'Submit access requests'),
('ACCESS_APPROVE', 'ACCESS', 'Approve access requests'),
('ACCESS_REVOKE', 'ACCESS', 'Revoke granted access'),

-- Database Asset Management
('ASSET_VIEW', 'ASSETS', 'View database assets'),
('ASSET_MANAGE', 'ASSETS', 'Manage database assets'),

-- Audit Management
('AUDIT_VIEW', 'AUDIT', 'View audit logs'),

-- Reports
('REPORT_VIEW', 'REPORTS', 'View governance reports');

SELECT * FROM permissions;