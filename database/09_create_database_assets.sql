
USE obsidian_db;

-- TABLE 7: DATABASE_ASSETS

CREATE TABLE database_assets (

    asset_id INT AUTO_INCREMENT PRIMARY KEY,

    asset_name VARCHAR(100) NOT NULL,

    database_type VARCHAR(50) NOT NULL,

    host VARCHAR(255) NOT NULL,

    port INT NOT NULL DEFAULT 3306,

    database_name VARCHAR(100) NOT NULL,

    environment ENUM(
        'DEVELOPMENT',
        'TESTING',
        'STAGING',
        'PRODUCTION'
    ) DEFAULT 'DEVELOPMENT',

    department_id INT,

    description VARCHAR(255),

    asset_status ENUM(
        'ACTIVE',
        'INACTIVE',
        'MAINTENANCE'
    ) DEFAULT 'ACTIVE',

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,

    CONSTRAINT fk_assets_department
        FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
        ON DELETE SET NULL
        ON UPDATE CASCADE,

    CONSTRAINT uq_database_asset
        UNIQUE (host, port, database_name)

) ENGINE=InnoDB;

SHOW TABLES;

DESCRIBE database_assets;
