CREATE DATABASE IF NOT EXISTS conference_db
    CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE conference_db;

CREATE TABLE users (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    login         VARCHAR(50)  NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    full_name     VARCHAR(150) NOT NULL,
    phone         VARCHAR(20)  NOT NULL,
    email         VARCHAR(100) NOT NULL,
    created_at    DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE rooms (
    id       INT PRIMARY KEY AUTO_INCREMENT,
    name     VARCHAR(100) NOT NULL,
    capacity INT NOT NULL,
    price    DECIMAL(10,2) NOT NULL
) ENGINE=InnoDB;

INSERT INTO rooms (name, capacity, price) VALUES
('Бизнес-центр «Зелёная Плаза»',    10, 19000.00),
('Бизнес-центр «Киберлайф',     25, 18000.00),
('Бизнес-центр «Осознание»',    50, 183000.00),
('Офисный-центр «Мирный атом»',    50, 48000.00),
('Бизнес-центр «Новый день»',    50, 12000.00),
('Бизнес-центр «Озарение»',    50, 13000.00),
('Бизнес-центр «Золатая Плаза»',    50, 28000.00),
('Бизнес-центр «Светлый источник»',    50, 1000.00),
('Бизнес-центр «Гордость»',    50, 1000.00),
('Бизнес-центр «Серебреная Плаза»',    50, 2000.00),
('Бизнес-центр «Эра будущего»',    50, 3000.00),
('Бизнес-центр «Красный расвет»',    50, 4000.00),
('Бизнес-центр «Древо идей»',    50, 5000.00),
('Бизнес-центр «Воут»',  100, 128000.00);

CREATE TABLE requests (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    user_id      INT NOT NULL,
    room_id      INT NOT NULL,
    start_date   DATE NOT NULL,
    payment      ENUM('наличные','карта','безналичный расчёт') NOT NULL,
    status       ENUM('Новая','Мероприятие назначено','Мероприятие завершено')
                 NOT NULL DEFAULT 'Новая',
    created_at   DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (room_id) REFERENCES rooms(id)
) ENGINE=InnoDB;

CREATE TABLE reviews (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    user_id    INT NOT NULL,
    request_id INT NOT NULL,
    rating     TINYINT NOT NULL CHECK (rating BETWEEN 1 AND 5),
    comment    TEXT,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)    REFERENCES users(id)    ON DELETE CASCADE,
    FOREIGN KEY (request_id) REFERENCES requests(id) ON DELETE CASCADE
) ENGINE=InnoDB;