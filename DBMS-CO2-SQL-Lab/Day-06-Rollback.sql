-- Activity 6: Transaction management - ROLLBACK
-- Objective: Undo an incorrect update with ROLLBACK, then perform a correct
--            update and keep it with COMMIT to see the difference.
-- Note: ROLLBACK only undoes uncommitted changes in InnoDB tables. Do not run
--       DDL statements (CREATE, ALTER, DROP, TRUNCATE) between the update and
--       the ROLLBACK, because they cause an implicit commit.

USE placement_db;

-- Task 1: Display the current fee of programme 4 (Aptitude and Reasoning)
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 4;                -- 2500.00

START TRANSACTION;

-- Task 2: Update the fee to an incorrect amount (the mistake)
UPDATE TrainingPrograms
SET Fee = 99999.00
WHERE ProgramID = 4;

-- Task 3: Display the modified fee
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 4;                -- 99999.00

-- Task 4: Undo the mistake
ROLLBACK;

-- Task 5: Retrieve the fee again; the original value is restored
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 4;                -- 2500.00

-- Task 6: Perform another update and keep it with COMMIT
START TRANSACTION;

-- A correct update: add 250 to the fee
UPDATE TrainingPrograms
SET Fee = Fee + 250
WHERE ProgramID = 4;

-- Display the modified fee
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 4;                -- 2750.00

-- COMMIT keeps the change; ROLLBACK would have undone it
COMMIT;

-- Verify that the change remains after the commit
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 4;                -- 2750.00
