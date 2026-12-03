/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Department Table Creation
Purpose : Creates a department table to store
          college department information
Author  : Georgekutty Sebastian
Date    : 03-12-2026
--------------------------------------------------
*/

USE college_db;

CREATE TABLE department
(
    department_id INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    building VARCHAR(50) DEFAULT 'Main Block'
);

-- Display the table structure
DESCRIBE department;