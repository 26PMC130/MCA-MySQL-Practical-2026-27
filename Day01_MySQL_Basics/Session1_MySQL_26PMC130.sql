/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Library Database Assignment
Purpose : Creates library_db with book and member
          tables using constraints
Author  : Georgekutty Sebastian
Date    : 03-12-2026
--------------------------------------------------
*/

CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- Book table
CREATE TABLE book
(
    book_id INT PRIMARY KEY AUTO_INCREMENT,          -- unique number, auto-generated
    title VARCHAR(150) NOT NULL,                     -- title cannot be empty
    isbn VARCHAR(20) UNIQUE,                         -- no two books share an ISBN
    price DECIMAL(8,2) CHECK (price > 0),            -- must be greater than zero
    publication_year INT CHECK (publication_year >= 1900)  -- must be 1900 or later
);

-- Member table
CREATE TABLE member
(
    member_id INT PRIMARY KEY AUTO_INCREMENT,        -- unique number, auto-generated
    member_name VARCHAR(60) NOT NULL,                -- name cannot be empty
    email VARCHAR(100) UNIQUE,                       -- no two members share an email
    membership_type VARCHAR(20) DEFAULT 'Regular',   -- Regular if no value is given
    age INT CHECK (age >= 18)                        -- must be at least 18
);

-- Show the tables and their structure
SHOW TABLES;
DESCRIBE book;
DESCRIBE member;