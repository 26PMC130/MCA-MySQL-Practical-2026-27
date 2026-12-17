-- Activity 7: Simple SELECT statements
-- Objective: View the data in the tables using SELECT, FROM, column
--            selection, * and column aliases (AS).

USE placement_db;

-- Task 1: Display all records from the Students table (12 rows)
SELECT * FROM Students;

-- Task 2: Display all records from the TrainingPrograms table (5 rows)
SELECT * FROM TrainingPrograms;

-- Task 3: Display all records from the Registrations table (7 rows)
SELECT * FROM Registrations;

-- Task 4: Display only StudentName, Department and CGPA from Students
SELECT StudentName, Department, CGPA
FROM Students;

-- Task 5: Display only ProgramName and Fee from TrainingPrograms
SELECT ProgramName, Fee
FROM TrainingPrograms;

-- Task 6: Display StudentID, ProgramID and Status from Registrations
SELECT StudentID, ProgramID, Status
FROM Registrations;

-- Task 7: Display names and CGPAs with meaningful column aliases
-- An alias only changes the heading in the result, not the table.
SELECT StudentName AS 'Student Name',
       CGPA        AS 'Cumulative GPA'
FROM Students;
