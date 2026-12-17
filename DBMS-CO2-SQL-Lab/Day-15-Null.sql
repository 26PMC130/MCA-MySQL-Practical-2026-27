-- Activity 15: Using IS NULL and IS NOT NULL
-- Objective: Find rows with missing (NULL) or present values.
-- Note: NULL means "no value". It cannot be tested with = or <>, because a
--       comparison with NULL is never true. Use IS NULL and IS NOT NULL.
--       The data already has NULLs: Lekha Mohan's City and the Score of
--       registration 1005.

USE placement_db;

-- Task 1: Students whose City is NULL (1 row: Lekha Mohan)
SELECT StudentID, StudentName, City
FROM Students
WHERE City IS NULL;

-- Task 2: Students whose City is NOT NULL (11 rows)
SELECT StudentID, StudentName, City
FROM Students
WHERE City IS NOT NULL;

-- Task 3: Registrations whose Score is NULL (1 row: registration 1005)
SELECT RegistrationID, StudentID, ProgramID, Status, Score
FROM Registrations
WHERE Score IS NULL;

-- Task 4: Registrations whose Score is NOT NULL (6 rows)
SELECT RegistrationID, StudentID, ProgramID, Status, Score
FROM Registrations
WHERE Score IS NOT NULL;

-- Task 5: Students whose CGPA is NULL, if such records exist
-- Every student has a CGPA, so 0 rows are returned.
SELECT StudentID, StudentName, CGPA
FROM Students
WHERE CGPA IS NULL;

-- Observation: = NULL never matches, even though Lekha Mohan's City is NULL.
-- This returns 0 rows, which is why IS NULL must be used instead.
SELECT StudentID, StudentName, City
FROM Students
WHERE City = NULL;
