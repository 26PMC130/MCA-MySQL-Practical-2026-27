/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Constraint Testing
Purpose : Inserts valid data, then tests whether
          each constraint rejects invalid data
Author  : Georgekutty Sebastian
Date    : 03-12-2026
--------------------------------------------------
*/

USE college_db;

-- Insert two departments
INSERT INTO department (department_name, building)
VALUES ('Computer Applications', 'Block A'),
       ('Commerce', 'Block B');

-- View the departments
SELECT * FROM department;

-- Insert one valid student
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Arun Kumar', 'arun@gmail.com', 21, '2026-06-01', 1);

-- View the student (student_id and status are filled automatically)
SELECT * FROM student;

-- ================= EXPERIMENTS (each should FAIL) =================

-- Experiment 1: Duplicate primary key (student_id 1 already exists)
-- Expected error: 1062 Duplicate entry '1' for key 'student.PRIMARY'
INSERT INTO student (student_id, student_name, email, age, admission_date, department_id)
VALUES (1, 'Test One', 'test1@gmail.com', 20, '2026-06-01', 1);

-- Experiment 2: NULL in a NOT NULL column (no student_name given)
-- Expected error: 1364 Field 'student_name' doesn't have a default value
INSERT INTO student (email, age, admission_date, department_id)
VALUES ('test2@gmail.com', 20, '2026-06-01', 1);

-- Experiment 3: Duplicate email (arun@gmail.com already exists)
-- Expected error: 1062 Duplicate entry 'arun@gmail.com' for key 'student.email'
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Test Three', 'arun@gmail.com', 20, '2026-06-01', 1);

-- Experiment 4: CHECK constraint violation (age below 18)
-- Expected error: 3819 Check constraint 'student_chk_1' is violated
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Test Four', 'test4@gmail.com', 15, '2026-06-01', 1);

-- Experiment 5: FOREIGN KEY violation (department 99 does not exist)
-- Expected error: 1452 Cannot add or update a child row: a foreign key constraint fails
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Test Five', 'test5@gmail.com', 20, '2026-06-01', 99);

-- Experiment 6: DEFAULT works (status is not given, so it should become 'Active')
-- Expected result: success, and status shows Active
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Meera', 'meera@gmail.com', 22, '2026-06-01', 2);

SELECT * FROM student;