/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Course Table Creation
Purpose : Creates a course table to store
          course details with constraints
Author  : Georgekutty Sebastian
Date    : 03-12-2026
--------------------------------------------------
*/

USE college_db;

CREATE TABLE course
(
    course_id INT PRIMARY KEY AUTO_INCREMENT,   -- unique number, auto-generated
    course_name VARCHAR(100) NOT NULL,          -- name cannot be empty
    course_code VARCHAR(20) UNIQUE,             -- no two courses share a code
    duration INT CHECK (duration > 0),          -- must be greater than zero
    fee DECIMAL(10,2) CHECK (fee >= 0),         -- cannot be negative
    status VARCHAR(20) DEFAULT 'Active'         -- Active if no value is given
);

-- Display the table structure
DESCRIBE course;