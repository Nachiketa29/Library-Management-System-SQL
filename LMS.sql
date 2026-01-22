create database LMS;

use lms;

-- (1) Members Table

create table members (
member_id int auto_increment primary key,
name varchar (100),
email varchar (100),
join_date date
);

-- (2) Categories Table

create table categories (
category_id int auto_increment primary key,
category_name varchar (100)
);

-- (3) Books Table

create table books (
book_id int auto_increment primary key,
title varchar (150),
author varchar (100),
category_id int,
foreign key (category_id) references categories(category_id)
);

-- (4) Borrow Table

create table borrow (
borrow_id int auto_increment primary key,
member_id int,
book_id int,
borrow_date date,
return_date date,
foreign key (member_id) references members (member_id),
foreign key (book_id) references books (book_id)
);

-- (5) Insert Members Data

INSERT INTO Members (name, email, join_date) VALUES
('Amit Sharma', 'amit@gmail.com', '2024-01-10'),
('Neha Verma', 'neha@gmail.com', '2024-02-15');

-- (6) Insert Categories

INSERT INTO Categories (category_name) VALUES
('Fiction'),
('Technology');

-- (7) Insert Books

INSERT INTO Books (title, author, category_id) VALUES
('Harry Potter', 'J.K. Rowling', 1),
('Learn SQL', 'John Smith', 2);

-- (8) Insert Borrow Records

INSERT INTO Borrow (member_id, book_id, borrow_date, return_date) VALUES
(1, 1, '2024-03-01', NULL),
(2, 2, '2024-03-05', '2024-03-12');
