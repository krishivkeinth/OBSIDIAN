USE obsidian_db;

-- TABLE 2: USERS

CREATE TABLE users(
	user_id INT auto_increment PRIMARY KEY,
    department_id INT,
    
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(120) NOT NULL UNIQUE,
    
    password_hash VARCHAR(120) NOT NULL,
    
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50),
    
    job_title VARCHAR(100),
    
    account_status ENUM(
		'ACTIVE',
        'INACTIVE',
        'LOCKED',
        'SUSPENDED'
        ) DEFAULT 'ACTIVE',
        
        last_login TIMESTAMP NULL,
        
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
        updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
        
        CONSTRAINT fk_users_department
			FOREIGN KEY (department_id)
            REFERENCES departments(department_id)
            ON DELETE SET NULL
            ON UPDATE CASCADE
	)ENGINE=InnoDB;
            
SHOW TABLES;

DESCRIBE USERS;