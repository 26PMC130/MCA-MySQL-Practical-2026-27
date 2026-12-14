-- Activity 2: Updating existing records
-- Objective: Update student details, programme fees and registrations
--            using UPDATE, SET, WHERE and arithmetic expressions.

USE placement_db;

-- Task 1: Change the city of student 103 (Rahul Nair)
UPDATE Students
SET City = 'Kottayam'
WHERE StudentID = 103;

-- Verify the update
SELECT StudentID, StudentName, City FROM Students WHERE StudentID = 103;

-- Task 2: Update the CGPA of student 108 (Basil Jacob)
UPDATE Students
SET CGPA = 7.20
WHERE StudentID = 108;

-- Verify the update
SELECT StudentID, StudentName, CGPA FROM Students WHERE StudentID = 108;

-- Task 3: Increase the fee of programme 2 by 10%
-- Multiplying by 1.10 adds 10% (5500.00 becomes 6050.00)
UPDATE TrainingPrograms
SET Fee = Fee * 1.10
WHERE ProgramID = 2;

-- Verify the update
SELECT ProgramID, ProgramName, Fee FROM TrainingPrograms WHERE ProgramID = 2;

-- Task 4: Change registration 1008 from Registered to Completed
UPDATE Registrations
SET Status = 'Completed'
WHERE RegistrationID = 1008;

-- Verify the update
SELECT * FROM Registrations WHERE RegistrationID = 1008;

-- Task 5: Add 5 bonus marks to every registration of programme 3
-- A NULL score stays NULL because NULL + 5 is still NULL
UPDATE Registrations
SET Score = Score + 5
WHERE ProgramID = 3;

-- Verify the update
SELECT RegistrationID, StudentID, Status, Score
FROM Registrations
WHERE ProgramID = 3;

-- Task 6: Mark every registration of programme 2 as Completed
UPDATE Registrations
SET Status = 'Completed'
WHERE ProgramID = 2;

-- Verify the update
SELECT RegistrationID, StudentID, Status, Score
FROM Registrations
WHERE ProgramID = 2;

-- Summary of all statuses after Activity 2
SELECT Status, COUNT(*) AS total
FROM Registrations
GROUP BY Status;
