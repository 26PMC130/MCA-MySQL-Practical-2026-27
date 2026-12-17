-- Activity 10: Conditional restrictions - Comparison operators
-- Objective: Filter rows with WHERE using >, <, =, <>, >= and <=.
-- Note: Rows with a NULL value are never returned by a comparison, because
--       a comparison with NULL is neither true nor false.

USE placement_db;

-- Task 1: Students whose CGPA is greater than 8.0 (5 rows)
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA > 8.0;

-- Task 2: Students whose CGPA is less than 6.0 (1 row)
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA < 6.0;

-- Task 3: Students whose CGPA is equal to 8.5 (1 row)
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA = 8.5;

-- Task 4: Students whose CGPA is not equal to 7.0 (12 rows)
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA <> 7.0;

-- Task 5: Students whose CGPA is greater than or equal to 7.0 (9 rows)
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 7.0;

-- Task 6: Students whose CGPA is less than or equal to 6.5 (3 rows)
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA <= 6.5;

-- Task 7: Training programmes whose fee is greater than Rs. 5,000 (3 rows)
SELECT ProgramName, Trainer, Fee
FROM TrainingPrograms
WHERE Fee > 5000;

-- Task 8: Registrations where the score is less than 50 (1 row)
-- Registration 1005 has a NULL score, so it is not returned.
SELECT RegistrationID, StudentID, ProgramID, Score
FROM Registrations
WHERE Score < 50;
