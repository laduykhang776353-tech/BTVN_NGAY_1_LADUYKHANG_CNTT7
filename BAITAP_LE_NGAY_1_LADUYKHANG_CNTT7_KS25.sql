
CREATE DATABASE Book_Worm_db;

USE Book_Worm_db;
CREATE TABLE authors(
	id INT PRIMARY KEY AUTO_INCREMENT,
    Full_name VARCHAR(100) NOT NULL,
    Birth_year INT ,
    Nationality VARCHAR(50) NOT NULL
);

-- TẠO BẢNG BOOKS
CREATE TABLE books (
	id INT PRIMARY KEY AUTO_INCREMENT,
	book_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) ,
    author_id INT NOT NULL ,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 ,
    publish_year INT,
    
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

-- TẠO BẢNG CUSTOMERS

CREATE TABLE customers(
	id INT PRIMARY KEY AUTO_INCREMENT,
    Full_name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15) UNIQUE,
    
    registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

