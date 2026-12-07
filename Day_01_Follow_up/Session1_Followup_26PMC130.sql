/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - Follow-up Exercise
Topic   : Managing and Querying the College Database
Purpose : Populates college_db, modifies data with
          UPDATE and DELETE, changes table structure
          with ALTER TABLE, and queries the data
Author  : Georgekutty Sebastian
Date    : 07-12-2026
--------------------------------------------------
*/

USE college_db;

-- ==================================================
-- PART A: POPULATING THE DATABASE
-- ==================================================

-- 1. Insert additional departments (Science got ID 4 and Arts got ID 5)
INSERT INTO department (department_name, building)
VALUES ('Science', 'Block C'),
       ('Arts', 'Block D');

-- 2. Insert additional students
-- Note: 'meera@gmail.com' was already used by Meera in Experiment 6,
-- and email is UNIQUE, so Meera Joseph uses a different email.
INSERT INTO student (student_name, email, age, admission_date, department_id)
VALUES ('Priya Sharma', 'priya@gmail.com', 19, '2026-06-15', 1),
       ('Rahul Nair', 'rahul@gmail.com', 22, '2025-06-01', 2),
       ('Meera Joseph', 'meera.joseph@gmail.com', 20, '2026-07-10', 1),
       ('Amit Singh', 'amit@gmail.com', 18, '2026-06-20', 4);

-- 3. Insert courses
INSERT INTO course (course_name, course_code, duration, fee, status)
VALUES ('BSc Computer Science', 'CS101', 3, 45000.00, 'Active'),
       ('BCom', 'CM101', 3, 30000.00, 'Active'),
       ('BA English', 'EN101', 3, 25000.00, 'Inactive');

-- Check the data
SELECT * FROM department;
SELECT * FROM student;
SELECT * FROM course;

-- ==================================================
-- PART B: MODIFYING DATA (UPDATE & DELETE)
-- ==================================================

-- Exercise 1: Move Arun Kumar to department 2 (Commerce)
-- email is UNIQUE, so it is safe to use in WHERE (works with Workbench safe mode)
UPDATE student
SET department_id = 2
WHERE email = 'arun@gmail.com';

SELECT * FROM student;

-- Exercise 2: Increase the fee of all courses by 10%
-- course_id > 0 matches every row but satisfies Workbench safe update mode
UPDATE course
SET fee = fee * 1.10
WHERE course_id > 0;

SELECT course_name, fee FROM course;

-- Exercise 3: Remove the student Amit Singh (dropped out)
DELETE FROM student
WHERE email = 'amit@gmail.com';

SELECT * FROM student;

-- Exercise 4: Safe delete practice
-- Department 1 still has students (Priya and Meera Joseph).
-- Expected error: 1451 Cannot delete or update a parent row:
--                 a foreign key constraint fails
-- Reason: the FOREIGN KEY in student refers to this department,
--         so MySQL refuses to delete a parent row that has child rows.
DELETE FROM department
WHERE department_id = 1;

-- Note: Deleting Science (department_id = 4) as written in the exercise
-- would SUCCEED here, because Amit Singh, the only student in Science,
-- was removed in Exercise 3. It only fails while students still refer to it.

-- ==================================================
-- PART C: ALTERING TABLE STRUCTURE
-- ==================================================

-- Exercise 5: Add a phone_number column to student
ALTER TABLE student
ADD COLUMN phone_number VARCHAR(15);

-- Exercise 6: Allow longer student names
ALTER TABLE student
MODIFY COLUMN student_name VARCHAR(100) NOT NULL;

-- Exercise 7: Remove the building column from department
ALTER TABLE department
DROP COLUMN building;

-- Verify the changes
DESCRIBE student;
DESCRIBE department;

-- ==================================================
-- PART D: QUERYING DATA
-- ==================================================

-- Exercise 8: Students older than 20 AND in department 1
-- (may return no rows, since no department 1 student is older than 20)
SELECT * FROM student
WHERE age > 20 AND department_id = 1;

-- Exercise 9: Students whose email ends with @gmail.com
SELECT * FROM student
WHERE email LIKE '%@gmail.com';

-- Exercise 10: All students, newest admission first
SELECT * FROM student
ORDER BY admission_date DESC;

-- Exercise 11: Total number of students
SELECT COUNT(*) AS total_students
FROM student;

-- Exercise 11: Average age of all students
SELECT AVG(age) AS average_age
FROM student;

-- Exercise 12: Number of students in each department
SELECT department_id, COUNT(*) AS student_count
FROM student
GROUP BY department_id;

-- Exercise 13: Student name, email and department name (INNER JOIN)
SELECT student.student_name, student.email, department.department_name
FROM student
INNER JOIN department
ON student.department_id = department.department_id;
