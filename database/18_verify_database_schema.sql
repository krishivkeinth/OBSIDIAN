USE obsidian_db;

SHOW TABLES;

SELECT
    COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'obsidian_db';

USE obsidian_db;

SHOW TABLES;