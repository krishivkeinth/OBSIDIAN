INSERT INTO user_roles (user_id, role_id)
SELECT u.user_id, r.role_id
FROM users u
CROSS JOIN roles r
WHERE u.username = 'admin'
AND r.role_name = 'SUPER_ADMIN';