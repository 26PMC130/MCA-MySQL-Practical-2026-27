-- Activity 3: Deleting records
-- Objective: Delete registrations using DELETE FROM and WHERE, verify the
--            result, and observe referential integrity (foreign key) rules.

USE placement_db;

-- Task 1: Delete one registration using its RegistrationID
SELECT * FROM Registrations WHERE RegistrationID = 1013;   -- row to be deleted

DELETE FROM Registrations
WHERE RegistrationID = 1013;

-- Verify the delete (no rows expected)
SELECT * FROM Registrations WHERE RegistrationID = 1013;

-- Task 2: Delete all cancelled registrations
SELECT * FROM Registrations WHERE Status = 'Cancelled';    -- rows to be deleted

DELETE FROM Registrations
WHERE Status = 'Cancelled';

-- Verify the delete (no rows expected)
SELECT * FROM Registrations WHERE Status = 'Cancelled';

-- Task 3: Delete all registrations of programme 2
-- Only the registrations are removed; the programme stays in TrainingPrograms.
SELECT * FROM Registrations WHERE ProgramID = 2;           -- rows to be deleted

DELETE FROM Registrations
WHERE ProgramID = 2;

-- Verify the delete (no rows expected)
SELECT * FROM Registrations WHERE ProgramID = 2;

-- Task 4: Verify that the intended records have been deleted
SELECT * FROM Registrations ORDER BY RegistrationID;       -- 7 rows remain

SELECT Status, COUNT(*) AS total
FROM Registrations
GROUP BY Status;

-- Expect 0: none of the deleted rows should still be present
SELECT COUNT(*) AS deleted_rows_still_present
FROM Registrations
WHERE RegistrationID = 1013
   OR Status = 'Cancelled'
   OR ProgramID = 2;

-- Task 5: Try to delete a student who has an associated registration
-- Student 101 still has registration 1001.
SELECT * FROM Registrations WHERE StudentID = 101;

-- Expected error: 1451 Cannot delete or update a parent row:
--                 a foreign key constraint fails
-- Reason: Registrations.StudentID is a FOREIGN KEY to Students. No delete rule
--         was defined, so MySQL uses the default (RESTRICT) and rejects the
--         delete while child rows still refer to the student.
-- Safe way: delete the student's registrations first, then the student.
DELETE FROM Students
WHERE StudentID = 101;

-- The student is still in the table
SELECT * FROM Students WHERE StudentID = 101;
