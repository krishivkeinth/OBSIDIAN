USE obsidian_db;

INSERT INTO users (
    department_id,
    username,
    email,
    password_hash,
    first_name,
    last_name,
    job_title,
    account_status
)
VALUES (
    2,
    'admin',
    'krieinth@gmail.com',
    'scrypt:32768:8:1$920piDQIbfPp2plP$e35a63ba6b8b6733c322604825edd8c1fb56cc4ce9dd1d0c0c857ed6a16802a035df43b4c9da3d1c958fa7fa66045d8605c4b7efb7b267568077eec3eb29cc94',
    'System',
    'Administrator',
    'System Administrator',
    'ACTIVE'
);

