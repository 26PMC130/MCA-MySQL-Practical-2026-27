-- Activity 1: Inserting records into tables
-- Objective: Insert students, training programmes and registrations
--            with different departments, cities, CGPAs, fees and statuses.

USE placement_db;

-- Insert 12 students (Lekha Mohan has no city, so City is NULL)
INSERT INTO Students (StudentID, StudentName, Gender, Department, Semester, CGPA, City)
VALUES (101, 'Arun Kumar',    'Male',   'MCA', 2, 8.50, 'Kottayam'),
       (102, 'Meera Joseph',  'Female', 'MCA', 4, 7.80, 'Idukki'),
       (103, 'Rahul Nair',    'Male',   'MBA', 2, 6.40, 'Ernakulam'),
       (104, 'Anjana Das',    'Female', 'MCA', 2, 9.10, 'Kottayam'),
       (105, 'Sneha Pillai',  'Female', 'BCA', 4, 7.20, 'Thrissur'),
       (106, 'Vishnu Raj',    'Male',   'MBA', 3, 5.90, 'Idukki'),
       (107, 'Divya',         'Female', 'BCA', 2, 8.30, 'Kottayam'),
       (108, 'Basil Jacob',   'Male',   'BCA', 3, 6.80, 'Ernakulam'),
       (109, 'Fathima Beevi', 'Female', 'MBA', 4, 8.80, 'Malappuram'),
       (110, 'Gokul Menon',   'Male',   'BCA', 2, 7.50, 'Thrissur'),
       (111, 'Anand Suresh',  'Male',   'MCA', 4, 7.10, 'Ernakulam'),
       (112, 'Lekha Mohan',   'Female', 'MBA', 2, 6.00, NULL);

-- Insert 5 training programmes (Duration is in days)
INSERT INTO TrainingPrograms (ProgramID, ProgramName, Trainer, Fee, Duration)
VALUES (1, 'Java Programming',         'Rajesh Menon', 6000.00, 30),
       (2, 'Python for Data Analysis', 'Sunitha Rao',  5500.00, 25),
       (3, 'Web Development',          'Rajesh Menon', 8500.00, 40),
       (4, 'Aptitude and Reasoning',   'Sunitha Rao',  2500.00, 15),
       (5, 'Communication Skills',     'Anil George',  3500.00, 20);

-- Insert 14 registrations (Registered, Completed and Cancelled)
-- Score is NULL where the training is not finished yet
INSERT INTO Registrations (RegistrationID, StudentID, ProgramID, RegistrationDate, Status, Score)
VALUES (1001, 101, 1, '2026-11-02', 'Completed',  82),
       (1002, 102, 1, '2026-11-02', 'Completed',  74),
       (1003, 103, 2, '2026-11-05', 'Registered', NULL),
       (1004, 104, 1, '2026-11-03', 'Completed',  91),
       (1005, 104, 3, '2026-11-10', 'Registered', NULL),
       (1006, 105, 2, '2026-11-05', 'Completed',  68),
       (1007, 106, 4, '2026-11-08', 'Cancelled',  NULL),
       (1008, 107, 3, '2026-11-10', 'Registered', 85),
       (1009, 108, 5, '2026-11-12', 'Cancelled',  NULL),
       (1010, 109, 3, '2026-11-10', 'Completed',  77),
       (1011, 110, 2, '2026-11-06', 'Registered', NULL),
       (1012, 111, 1, '2026-11-04', 'Completed',  45),
       (1013, 101, 3, '2026-11-11', 'Registered', NULL),
       (1014, 103, 4, '2026-11-09', 'Cancelled',  NULL);

-- Verify the inserted records
SELECT * FROM Students;
SELECT * FROM TrainingPrograms;
SELECT * FROM Registrations;

-- Count the registrations by status
SELECT Status, COUNT(*) AS total
FROM Registrations
GROUP BY Status;
