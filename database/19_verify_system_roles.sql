USE obsidian_db;

SELECT
    role_id,
    role_name,
    description
FROM roles
ORDER BY role_id;