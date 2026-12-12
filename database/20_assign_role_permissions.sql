USE obsidian_db;

-- SUPER_ADMIN: All permissions
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
CROSS JOIN permissions p
WHERE r.role_name = 'SUPER_ADMIN';

-- SECURITY_ADMIN
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
JOIN permissions p
WHERE r.role_name = 'SECURITY_ADMIN'
AND p.permission_name IN (
    'USER_VIEW', 'USER_CREATE', 'USER_EDIT',
    'ROLE_VIEW', 'ROLE_CREATE', 'ROLE_EDIT', 'ROLE_MANAGE',
    'PERMISSION_VIEW', 'PERMISSION_MANAGE',
    'ACCESS_REQUEST', 'ACCESS_APPROVE', 'ACCESS_REVOKE',
    'ASSET_VIEW', 'AUDIT_VIEW', 'REPORT_VIEW'
);

-- DATABASE_ADMIN
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
JOIN permissions p
WHERE r.role_name = 'DATABASE_ADMIN'
AND p.permission_name IN (
    'ASSET_VIEW', 'ASSET_MANAGE',
    'ACCESS_REQUEST', 'ACCESS_REVOKE'
);

-- APPROVER
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
JOIN permissions p
WHERE r.role_name = 'APPROVER'
AND p.permission_name IN (
    'USER_VIEW', 'ASSET_VIEW', 'ACCESS_APPROVE'
);

-- DEVELOPER
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
JOIN permissions p
WHERE r.role_name = 'DEVELOPER'
AND p.permission_name IN (
    'ASSET_VIEW', 'ACCESS_REQUEST'
);

-- AUDITOR
INSERT INTO role_permissions (role_id, permission_id)
SELECT r.role_id, p.permission_id
FROM roles r
JOIN permissions p
WHERE r.role_name = 'AUDITOR'
AND p.permission_name IN (
    'USER_VIEW', 'ASSET_VIEW', 'AUDIT_VIEW', 'REPORT_VIEW'
);