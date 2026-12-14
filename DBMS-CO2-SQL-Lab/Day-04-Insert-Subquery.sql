-- Activity 4: Inserting records using a subquery
-- Objective: Copy students with CGPA >= 8.0 from Students into
--            ScholarshipStudents using INSERT INTO ... SELECT.

USE placement_db;

-- Task 1: Insert all eligible students (CGPA >= 8.0) using a subquery
-- The SELECT supplies the rows, so there is no VALUES keyword.
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0;

-- Task 2: Display all records in ScholarshipStudents (4 rows expected)
SELECT * FROM ScholarshipStudents;

-- Task 3: Change the CGPA of one student so that the student becomes eligible
-- Student 110 (Gokul Menon) improves from 7.50 to 8.10
SELECT StudentID, StudentName, CGPA FROM Students WHERE StudentID = 110;

UPDATE Students
SET CGPA = 8.10
WHERE StudentID = 110;

-- Verify the update
SELECT StudentID, StudentName, CGPA FROM Students WHERE StudentID = 110;

-- ScholarshipStudents is a separate table, so he is not in it yet (0 rows)
SELECT * FROM ScholarshipStudents WHERE StudentID = 110;

-- Task 4: Insert only the newly eligible students
-- NOT IN skips students already in ScholarshipStudents, so there is no
-- duplicate primary key error.
INSERT INTO ScholarshipStudents (StudentID, StudentName, Department, CGPA)
SELECT StudentID, StudentName, Department, CGPA
FROM Students
WHERE CGPA >= 8.0
  AND StudentID NOT IN (SELECT StudentID FROM ScholarshipStudents);

-- Task 5: Verify that the scholarship table contains the expected records
SELECT * FROM ScholarshipStudents ORDER BY StudentID;      -- 5 rows expected
SELECT COUNT(*) AS total_scholarship_students FROM ScholarshipStudents;

-- Cross-check against the original table (should list the same 5 students)
SELECT StudentID, StudentName, CGPA
FROM Students
WHERE CGPA >= 8.0
ORDER BY StudentID;
