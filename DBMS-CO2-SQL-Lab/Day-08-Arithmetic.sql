-- Activity 8: Arithmetic operators in SQL statements
-- Objective: Use +, -, * and / inside SELECT to calculate revised fees and
--            student performance figures.
-- Note: These queries only display calculated values. They do not change
--       the data stored in the tables.

USE placement_db;

-- Task 1: Programme fee with an additional Rs. 500 administrative charge
SELECT ProgramName,
       Fee,
       Fee + 500 AS 'Fee with Admin Charge'
FROM TrainingPrograms;

-- Task 2: Programme fee after a 10% increase (multiply by 1.10)
SELECT ProgramName,
       Fee,
       Fee * 1.10 AS 'Fee after 10% Increase'
FROM TrainingPrograms;

-- Task 3: Programme fee after a 15% discount (multiply by 0.85)
SELECT ProgramName,
       Fee,
       Fee * 0.85 AS 'Fee after 15% Discount'
FROM TrainingPrograms;

-- Task 4: CGPA multiplied by 10 as a percentage-equivalent indicator
-- (for practice purposes only)
SELECT StudentName,
       CGPA,
       CGPA * 10 AS 'Percentage Equivalent'
FROM Students;

-- Task 5: CGPA and the difference between the CGPA and 8.0
-- A positive value means above 8.0, a negative value means below 8.0
SELECT StudentName,
       CGPA,
       CGPA - 8.0 AS 'Difference from 8.0'
FROM Students;

-- Task 6: Registration score increased by 5 bonus marks
-- A NULL score stays NULL because NULL + 5 is still NULL
SELECT RegistrationID,
       Score,
       Score + 5 AS 'Score with Bonus'
FROM Registrations;

-- Task 7: Remaining fee after deducting a Rs. 1,000 advance payment
SELECT ProgramName,
       Fee,
       Fee - 1000 AS 'Remaining Fee'
FROM TrainingPrograms;

-- Division (/) example: half of each programme fee
SELECT ProgramName,
       Fee,
       Fee / 2 AS 'Half Fee'
FROM TrainingPrograms;
