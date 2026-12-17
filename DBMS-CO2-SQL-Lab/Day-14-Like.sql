-- Activity 14: Using LIKE
-- Objective: Search text with patterns using LIKE and the wildcards % and _.
-- Note: % matches any number of characters (including none) and _ matches
--       exactly one character. LIKE ignores upper and lower case by default.

USE placement_db;

-- Task 1: Students whose names begin with 'A' (3 rows)
SELECT StudentName
FROM Students
WHERE StudentName LIKE 'A%';

-- Task 2: Students whose names end with 'a' (1 row)
SELECT StudentName
FROM Students
WHERE StudentName LIKE '%a';

-- Task 3: Students whose names contain the letters 'an' (3 rows)
SELECT StudentName
FROM Students
WHERE StudentName LIKE '%an%';

-- Task 4: Students whose names have 'a' as the second character (3 rows)
-- _ stands for the first character, then 'a', then anything.
SELECT StudentName
FROM Students
WHERE StudentName LIKE '_a%';

-- Task 5: Training programmes whose names contain the word 'Java' (1 row)
SELECT ProgramName, Trainer, Fee
FROM TrainingPrograms
WHERE ProgramName LIKE '%Java%';

-- Task 6: Students whose names contain exactly five characters (1 row)
-- Five underscores match exactly five characters. Spaces count as characters,
-- so only the single-word name 'Divya' matches.
SELECT StudentName
FROM Students
WHERE StudentName LIKE '_____';
