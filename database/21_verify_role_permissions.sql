USE obsidian_db;

SELECT
    r.role_name,
    COUNT(rp.permission_id) AS total_permissions
FROM roles r
LEFT JOIN role_permissions rp
    ON r.role_id = rp.role_id
GROUP BY r.role_id, r.role_name
ORDER BY r.role_id;