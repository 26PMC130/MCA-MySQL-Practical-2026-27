-- Activity 12: Using IN
-- Objective: Match a column against a list of values with IN.
-- Note: IN ('MCA', 'MBA') is a shorter way of writing
--       Department = 'MCA' OR Department = 'MBA'. A NULL value is never
--       matched by IN.

USE placement_db;

-- Task 1: Students in the MCA, MBA or BCA departments (12 rows)
SELECT StudentName, Department
FROM Students
WHERE Department IN ('MCA', 'MBA', 'BCA');

-- Task 2: Students from Kottayam, Idukki or Ernakulam (8 rows)
-- Lekha Mohan has a NULL city, so she is not returned.
SELECT StudentName, City
FROM Students
WHERE City IN ('Kottayam', 'Idukki', 'Ernakulam');

-- Task 3: Registrations whose status is Registered or Completed (7 rows)
SELECT RegistrationID, StudentID, ProgramID, Status
FROM Registrations
WHERE Status IN ('Registered', 'Completed');

-- Task 4: Programmes conducted by either of two trainers (3 rows)
SELECT ProgramName, Trainer, Fee
FROM TrainingPrograms
WHERE Trainer IN ('Rajesh Menon', 'Anil George');

-- Task 5: Students in Semester 2, 3 or 4 (12 rows)
SELECT StudentName, Semester
FROM Students
WHERE Semester IN (2, 3, 4);

-- Extra: IN filtering out some rows (MCA and MBA only, 8 rows)
SELECT StudentName, Department
FROM Students
WHERE Department IN ('MCA', 'MBA');
