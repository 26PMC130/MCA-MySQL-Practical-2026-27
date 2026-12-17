-- Activity 13: Using ALL with a subquery
-- Objective: Compare a value with every value returned by a subquery.
-- Note: "> ALL (subquery)" is true only when the value is greater than EVERY
--       value returned by the subquery, i.e. greater than the highest one.
--       If the subquery returns a NULL, no row can pass the comparison.

USE placement_db;

-- Task 1: Students whose CGPA is greater than ALL CGPAs of BCA students
-- The highest BCA CGPA is 8.30 (Divya), so a student needs more than 8.30.
SELECT StudentName, Department, CGPA
FROM Students
WHERE CGPA > ALL (SELECT CGPA FROM Students WHERE Department = 'BCA');   -- 3 rows

-- The values the subquery produces (BCA students)
SELECT StudentName, CGPA
FROM Students
WHERE Department = 'BCA';

-- Task 2: Registrations whose score is greater than ALL scores in programme 3
-- Programme 3 has a registration with a NULL score (1005), so the comparison
-- is unknown for every row and NO rows are returned (0 rows).
SELECT RegistrationID, StudentID, ProgramID, Score
FROM Registrations
WHERE Score > ALL (SELECT Score FROM Registrations WHERE ProgramID = 3);

-- Task 2 again, ignoring the NULL scores in the subquery
-- The highest non-null score in programme 3 is 90, so only 91 passes (1 row).
SELECT RegistrationID, StudentID, ProgramID, Score
FROM Registrations
WHERE Score > ALL (SELECT Score FROM Registrations
                   WHERE ProgramID = 3 AND Score IS NOT NULL);

-- Task 3: Programmes whose fee is greater than ALL fees of one trainer's programmes
-- Sunitha Rao's programmes cost 6050.00 and 2750.00, so a fee must exceed 6050.00.
-- The comparison set is not empty, as the manual requires (2 rows).
SELECT ProgramName, Trainer, Fee
FROM TrainingPrograms
WHERE Fee > ALL (SELECT Fee FROM TrainingPrograms WHERE Trainer = 'Sunitha Rao');
