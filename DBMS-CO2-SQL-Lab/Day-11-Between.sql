-- Activity 11: Using BETWEEN
-- Objective: Select rows whose value lies in a range using BETWEEN ... AND.
-- Note: The boundary values are INCLUDED. BETWEEN 7.0 AND 8.5 is the same as
--       >= 7.0 AND <= 8.5.

USE placement_db;

-- Task 1: Students whose CGPA is between 7.0 and 8.5 (7 rows)
-- Arun Kumar (8.50) is on the upper boundary and is included.
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA BETWEEN 7.0 AND 8.5;

-- Task 2: Students whose CGPA is between 6.0 and 7.5 (5 rows)
-- Lekha Mohan (6.00) is on the lower boundary and is included.
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA BETWEEN 6.0 AND 7.5;

-- Task 3: Training programmes with fees between Rs. 3,000 and Rs. 8,000 (3 rows)
SELECT ProgramName, Trainer, Fee
FROM TrainingPrograms
WHERE Fee BETWEEN 3000 AND 8000;

-- Task 4: Registrations with scores between 60 and 80 (1 row)
-- Rows with a NULL score are not returned.
SELECT RegistrationID, StudentID, ProgramID, Score
FROM Registrations
WHERE Score BETWEEN 60 AND 80;

-- Task 5: Students whose semester is between 2 and 4 (12 rows)
SELECT StudentName, Department, Semester
FROM Students
WHERE Semester BETWEEN 2 AND 4;

-- Observation: boundaries are included in BETWEEN. With > and < instead,
-- Lekha Mohan (6.00) is left out (4 rows).
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA > 6.0 AND CGPA < 7.5;
