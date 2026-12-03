/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Student Table Creation
Purpose : Creates a student table to store
          student details with constraints
Author  : Georgekutty Sebastian
Date    : 03-12-2026
--------------------------------------------------
*/

USE college_db;

CREATE TABLE student
(
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(60) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    age INT CHECK (age >= 18),
    admission_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active',
    department_id INT NOT NULL,
    FOREIGN KEY (department_id)
    REFERENCES department(department_id)
);

-- Display the table structure
DESCRIBE student;