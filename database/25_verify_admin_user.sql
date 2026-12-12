SELECT
    u.user_id,
    u.username,
    u.email,
    r.role_name,
    u.account_status
FROM users u
JOIN user_roles ur ON u.user_id = ur.user_id
JOIN roles r ON ur.role_id = r.role_id
WHERE u.username = 'admin';