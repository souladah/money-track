DROP DATABASE IF EXISTS money_tracker;

CREATE DATABASE IF NOT EXISTS money_tracker;
USE money_tracker;

CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL
);

CREATE TABLE IF NOT EXISTS transactions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    amount DECIMAL(10, 2) NOT NULL CHECK (amount > 0),
    description TEXT NOT NULL,
    type ENUM('income', 'expense') NOT NULL,
    transaction_date DATETIME NOT NULL,
    category_id INT NOT NULL,
    CONSTRAINT FK_CATEGORY FOREIGN KEY (category_id) REFERENCES categories(id)
);
