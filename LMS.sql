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
