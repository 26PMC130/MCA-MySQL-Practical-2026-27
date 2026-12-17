-- Activity 9: Using DISTINCT
-- Objective: Remove duplicate values from query results to see the variety
--            of departments, cities, statuses, semesters and programmes.

USE placement_db;

-- Task 1: The different departments in Students (3 rows: MCA, MBA, BCA)
SELECT DISTINCT Department
FROM Students;

-- Task 2: The different cities students come from
-- NULL counts as one value in DISTINCT (6 rows including NULL)
SELECT DISTINCT City
FROM Students;

-- Task 3: The different registration statuses
-- Cancelled does not appear because those rows were deleted in Activity 3
SELECT DISTINCT Status
FROM Registrations;

-- Task 4: The different semesters (2, 3 and 4)
SELECT DISTINCT Semester
FROM Students;

-- Task 5: The unique combinations of Department and City
-- A row repeats only if both columns match another row (10 rows)
SELECT DISTINCT Department, City
FROM Students;

-- Task 6: The different programmes students have registered for
-- Only programmes 1 and 3 have registrations left (2 rows)
SELECT DISTINCT ProgramID
FROM Registrations;
