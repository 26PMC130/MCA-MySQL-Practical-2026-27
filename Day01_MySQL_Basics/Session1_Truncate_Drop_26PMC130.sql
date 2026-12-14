/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - Part C and Part D
Topic   : TRUNCATE TABLE and DROP TABLE
Purpose : Practises emptying a table with TRUNCATE,
          removing tables with DROP, and explains
          how foreign keys affect both commands
Author  : Georgekutty Sebastian
Date    : 11-12-2026
--------------------------------------------------
*/

USE college_db;

-- ==================================================
-- PART C: TRUNCATE TABLE
-- ==================================================

-- Q13: Create a copy of the department table.
-- The copy gets the columns and rows, but not PRIMARY KEY,
-- UNIQUE or AUTO_INCREMENT, so the IDs are typed manually below.
CREATE TABLE department_copy AS SELECT * FROM department;

SELECT * FROM department_copy;
DESCRIBE department_copy;

-- Insert three more rows into the copy
INSERT INTO department_copy (department_id, department_name)
VALUES (10, 'Physics'),
       (11, 'Chemistry'),
       (12, 'Mathematics');

SELECT COUNT(*) AS total_rows FROM department_copy;   -- 7 rows

-- Empty the copy and verify
TRUNCATE TABLE department_copy;

SELECT COUNT(*) AS total_rows FROM department_copy;   -- 0 rows

-- Q14: Two differences between TRUNCATE TABLE and DELETE FROM
-- 1. WHERE clause: DELETE FROM can use a WHERE clause to remove only
--    selected rows, but TRUNCATE TABLE always removes all the rows.
-- 2. Auto-increment and rollback: TRUNCATE resets the AUTO_INCREMENT
--    counter to 1 and cannot be rolled back, while DELETE keeps the
--    counter and can be rolled back inside a transaction.
-- (TRUNCATE is also faster because it does not delete row by row.)

-- Q15: Truncating a table that is referenced by a FOREIGN KEY.
-- Expected error: 1701 Cannot truncate a table referenced in a
--                 foreign key constraint
-- Reason: student.department_id refers to department, so MySQL will not
--         empty the parent table without checking the rows.
-- Safe workaround: back up the data, remove or delete the child rows in
-- student first (or use DELETE instead of TRUNCATE), then use
-- SET FOREIGN_KEY_CHECKS = 0 before TRUNCATE and set it back to 1 after.
TRUNCATE TABLE department;

-- ==================================================
-- PART D: DROP TABLE
-- ==================================================

-- Q16: Create a table, insert one row, drop it and verify
CREATE TABLE temp_test (
    id   INT PRIMARY KEY,
    note VARCHAR(50)
);

INSERT INTO temp_test (id, note)
VALUES (1, 'This table will be dropped');

SELECT * FROM temp_test;

DROP TABLE temp_test;

SHOW TABLES;   -- temp_test is no longer listed

-- Q17: Drop department_copy only if it exists
DROP TABLE IF EXISTS department_copy;
-- IF EXISTS is useful because the script can be run again and again.
-- If the table is already gone, MySQL gives only a warning instead of
-- Error 1051 (Unknown table), so the script does not stop in the middle.

-- Without IF EXISTS the same command now fails with Error 1051,
-- because department_copy has already been dropped.
DROP TABLE department_copy;

-- Q18: DROP TABLE department fails while student refers to it.
-- Reason: student.department_id is a FOREIGN KEY to department, so MySQL
-- will not drop a parent table that a child table still depends on.
-- Steps (described only, not executed):
--   1. Back up the data if needed.
--   2. Delete or reassign the student rows that refer to department.
--   3. Drop the foreign key (ALTER TABLE student DROP FOREIGN KEY ...)
--      or drop the student table first.
--   4. Then run DROP TABLE department;
-- General rule: drop child tables before parent tables.
