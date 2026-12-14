/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - Part E
Topic   : Integrated Challenge on library_db
Purpose : Combines SHOW, DESCRIBE, CREATE INDEX,
          ALTER TABLE and TRUNCATE on the book table
          and explains why ALTER is better than DROP
Author  : Georgekutty Sebastian
Date    : 11-12-2026
--------------------------------------------------
*/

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
