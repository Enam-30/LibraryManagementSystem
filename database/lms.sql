create database if not exists library_db default character set utf8mb4;
use library_db;
create table if not exists users(
	user_id int auto_increment primary key,
    first_name varchar(100) not null,
    last_name varchar(100) not null, 
    email varchar(120) not null unique,
    password varchar(255),
    role varchar(20) not null default 'USER',
    phone_no varchar(120) not null,
    address text(250), 
    created_at timestamp default current_timestamp);
    
INSERT INTO users (first_name, last_name, email, password, role, phone_no)
VALUES ('Admin', 'test', 'admin@library.com', 'admin123', 'ADMIN', "84848454545")
ON DUPLICATE KEY UPDATE email = email;

CREATE TABLE IF NOT EXISTS books (
    book_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(250) NOT NULL,
    author VARCHAR(250) NOT NULL,
    category VARCHAR(120),
    isbn VARCHAR(30),
    publisher VARCHAR(250),
    total_copies INT NOT NULL,
    available_copies INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'AVAILABLE'
);

CREATE TABLE IF NOT EXISTS book_issued (
    issue_id INT AUTO_INCREMENT PRIMARY KEY,
    book_id INT NOT NULL,
    user_id INT NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    return_date DATE DEFAULT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'ISSUED',
    book_condition VARCHAR(100),
    assignment_notes TEXT,
    return_notes TEXT,

    CONSTRAINT fk_issue_book
        FOREIGN KEY (book_id)
        REFERENCES books(book_id),

    CONSTRAINT fk_issue_user
        FOREIGN KEY (user_id)
        REFERENCES users(user_id)
);



