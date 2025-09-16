DROP TABLE IF EXISTS worker;
DROP TABLE IF EXISTS position;

CREATE TABLE IF NOT EXISTS position (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    created_date DATETIME NOT NULL
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS worker (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    last_name VARCHAR(200) NOT NULL,
    title VARCHAR(200) NOT NULL,
    personal_identification VARCHAR(20) NOT NULL,
    years_of_experience INT NOT NULL,
    is_active BOOLEAN NOT NULL,
    is_chief BOOLEAN NOT NULL,
    salary_per_hour INT NOT NULL,
    position_id INT NOT NULL,
    created_date DATETIME NOT NULL,
    CONSTRAINT fk_worker_position FOREIGN KEY (position_id) REFERENCES `position`(id)
) ENGINE=InnoDB;
