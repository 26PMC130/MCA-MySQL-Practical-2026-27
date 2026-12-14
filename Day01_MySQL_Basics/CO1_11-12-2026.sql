/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - Part C, Part D and Part E
Topic   : TRUNCATE, DROP and Integrated Challenge
Purpose : Part C and D practise TRUNCATE TABLE and
          DROP TABLE on college_db. Part E combines
          SHOW, DESCRIBE, CREATE INDEX, ALTER TABLE
          and TRUNCATE on library_db
Author  : Georgekutty Sebastian
Date    : 14-12-2026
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

-- ==================================================
-- PART E: INTEGRATED CHALLENGE (library_db)
-- ==================================================

USE library_db;

-- ==================================================
-- Q19: SINGLE SCRIPT USING library_db
-- ==================================================

-- 1. List all tables
SHOW TABLES;

-- 2. Display the structure of book and member
DESCRIBE book;
DESCRIBE member;

-- 3. Create an index on the title column.
-- An index works like the index of a textbook: searches on title
-- become faster because MySQL does not have to read every row.
CREATE INDEX idx_book_title ON book(title);

-- 4. Add a publisher column to book
ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

-- 5. Rename publisher to publisher_name
ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

-- 6. Show the final structure of book (and its indexes)
DESCRIBE book;
SHOW INDEX FROM book;

-- ==================================================
-- Q20: SAFE RESET OF THE book TABLE
-- ==================================================

-- Put some test rows in the table first
INSERT INTO book (title, isbn, price, publication_year, publisher_name)
VALUES ('Database System Concepts', '978-0078022159', 799.00, 2019, 'McGraw Hill'),
       ('Learning SQL', '978-0596520830', 550.50, 2020, 'OReilly'),
       ('MySQL Cookbook', '978-1492093169', 650.00, 2021, 'OReilly');

SELECT * FROM book;

-- TRUNCATE removes all rows AND resets AUTO_INCREMENT to 1 in one step,
-- while the table structure is kept.
-- DELETE FROM book would remove the rows but keep the counter, so a
-- second command (ALTER TABLE book AUTO_INCREMENT = 1) would be needed.
-- TRUNCATE is also faster because it does not delete row by row.
TRUNCATE TABLE book;

-- Confirm the row count is zero
SELECT COUNT(*) AS total_rows FROM book;   -- 0

-- ==================================================
-- Q21: WHY ALTER TABLE IS BETTER THAN DROP AND RECREATE
-- ==================================================
-- Reason 1: ALTER TABLE keeps the existing data. DROP TABLE deletes every
--           row permanently, so data can be lost if the backup or reload fails.
-- Reason 2: ALTER TABLE keeps the indexes, constraints, foreign keys and
--           permissions. Dropping a table removes them, and they would all
--           have to be rebuilt exactly. Tables referenced by a FOREIGN KEY
--           cannot even be dropped.
-- Acceptable case: in a development or test database where the table is
--           empty or holds only disposable data, dropping and recreating
--           is quick, safe and gives a clean start.
