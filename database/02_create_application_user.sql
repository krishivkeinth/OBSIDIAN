-- ============================================
-- OBSIDIAN - Application User Configuration
-- ============================================

CREATE USER IF NOT EXISTS 'obsidian_app'@'localhost'
IDENTIFIED BY '#NetherPortal';

GRANT ALL PRIVILEGES ON obsidian_db.*
TO 'obsidian_app'@'localhost';

SHOW GRANTS FOR 'obsidian_app'@'localhost';