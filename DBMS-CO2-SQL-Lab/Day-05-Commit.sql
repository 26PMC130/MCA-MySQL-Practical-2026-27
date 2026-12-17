-- Activity 5: Transaction management - COMMIT
-- Objective: Update a training fee inside a transaction and make the
--            change permanent with COMMIT.
-- Note: Do not run DDL statements (CREATE, ALTER, DROP, TRUNCATE) inside the
--       transaction, because they cause an implicit commit.

USE placement_db;

-- Task 1: Display the existing fee of programme 1 (Java Programming)
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;                -- 6000.00

-- Start the transaction (switches off autocommit until COMMIT or ROLLBACK)
START TRANSACTION;

-- Task 2: Increase the programme fee by 500
UPDATE TrainingPrograms
SET Fee = Fee + 500
WHERE ProgramID = 1;

-- Task 3: Verify the updated fee (visible inside this transaction)
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;                -- 6500.00

-- Task 4: Make the change permanent
COMMIT;

-- Task 5: Verify that the updated fee remains available after the commit
SELECT ProgramID, ProgramName, Fee
FROM TrainingPrograms
WHERE ProgramID = 1;                -- 6500.00
