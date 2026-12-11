/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - Scenario Task
Topic   : Designing a Database for CityCare Hospital
Purpose : Creates citycare_db with department, doctor,
          patient and appointment tables, inserts
          sample data and tests the constraints
Author  : Georgekutty Sebastian
Date    : 07-12-2026
--------------------------------------------------
*/

-- ==================================================
-- STEP 1: DATABASE CREATION
-- ==================================================
CREATE DATABASE citycare_db;
USE citycare_db;

-- ==================================================
-- STEP 3: CREATE TABLE STATEMENTS
-- Parent tables are created before child tables so that
-- the FOREIGN KEY always has a table to refer to.
-- ==================================================

-- Table 1: department (parent table)
-- department_name is UNIQUE because each department has a unique name.
CREATE TABLE department (
    department_id   INT AUTO_INCREMENT PRIMARY KEY,
    department_name VARCHAR(50) NOT NULL UNIQUE,
    floor_number    INT NOT NULL
);

-- Table 2: doctor (child of department)
-- registration_number and email are UNIQUE as required by the scenario.
-- department_id is NOT NULL because every doctor belongs to exactly one
-- department; the FOREIGN KEY makes sure that department exists.
CREATE TABLE doctor (
    doctor_id           INT AUTO_INCREMENT PRIMARY KEY,
    registration_number VARCHAR(20) NOT NULL UNIQUE,
    doctor_name         VARCHAR(60) NOT NULL,
    specialization      VARCHAR(50) NOT NULL,
    email               VARCHAR(100) NOT NULL UNIQUE,
    department_id       INT NOT NULL,
    FOREIGN KEY (department_id) REFERENCES department(department_id)
);

-- Table 3: patient
-- phone_number is UNIQUE so no two patients share a number.
-- The CHECK constraint allows only the 8 standard blood groups.
CREATE TABLE patient (
    patient_id    INT AUTO_INCREMENT PRIMARY KEY,
    patient_name  VARCHAR(60) NOT NULL,
    date_of_birth DATE NOT NULL,
    phone_number  VARCHAR(15) NOT NULL UNIQUE,
    blood_group   VARCHAR(3) NOT NULL,
    CHECK (blood_group IN ('A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'))
);

-- Table 4: appointment (child of doctor and patient)
-- status defaults to 'Scheduled' and the CHECK limits it to valid values.
-- UNIQUE (doctor_id, appointment_datetime) stops a doctor from being booked
-- twice at the same time, which solves the scheduling conflicts problem.
CREATE TABLE appointment (
    appointment_id       INT AUTO_INCREMENT PRIMARY KEY,
    appointment_datetime DATETIME NOT NULL,
    doctor_id            INT NOT NULL,
    patient_id           INT NOT NULL,
    status               VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    CHECK (status IN ('Scheduled', 'Completed', 'Cancelled')),
    UNIQUE (doctor_id, appointment_datetime)
);

-- ==================================================
-- STEP 4: VERIFY THE STRUCTURE
-- ==================================================
SHOW TABLES;
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE patient;
DESCRIBE appointment;

-- ==================================================
-- STEP 5: POPULATE THE DATABASE
-- ==================================================

-- Departments (IDs 1 to 4)
INSERT INTO department (department_name, floor_number)
VALUES ('Cardiology', 2),
       ('Pediatrics', 3),
       ('Orthopedics', 1),
       ('General Medicine', 1);

-- Doctors
INSERT INTO doctor (registration_number, doctor_name, specialization, email, department_id)
VALUES ('KMC10234', 'Dr. Anil Menon', 'Cardiologist', 'anil.menon@citycare.com', 1),
       ('KMC10587', 'Dr. Sneha Pillai', 'Pediatrician', 'sneha.pillai@citycare.com', 2),
       ('KMC11002', 'Dr. Rajan Thomas', 'Orthopedic Surgeon', 'rajan.thomas@citycare.com', 3),
       ('KMC11349', 'Dr. Latha Nair', 'General Physician', 'latha.nair@citycare.com', 4);

-- Patients
INSERT INTO patient (patient_name, date_of_birth, phone_number, blood_group)
VALUES ('Arun Kumar', '1990-03-14', '9876543210', 'O+'),
       ('Meera Joseph', '2015-08-22', '9876543211', 'A+'),
       ('Rahul Nair', '1985-11-05', '9876543212', 'B-'),
       ('Priya Sharma', '2001-01-30', '9876543213', 'AB+');

-- Appointments (status is left out in the first one to show the DEFAULT)
INSERT INTO appointment (appointment_datetime, doctor_id, patient_id)
VALUES ('2026-12-15 10:00:00', 1, 1);

INSERT INTO appointment (appointment_datetime, doctor_id, patient_id, status)
VALUES ('2026-12-16 11:30:00', 2, 2, 'Scheduled'),
       ('2026-12-01 09:00:00', 3, 3, 'Completed'),
       ('2026-12-17 14:00:00', 4, 4, 'Cancelled');

-- Check the data
SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;

-- ==================================================
-- STEP 6: TEST THE CONSTRAINTS
-- Each statement below is MEANT to fail. Run them one by one.
-- ==================================================

-- Experiment 1: Doctor with a department_id that does not exist
-- Expected error: 1452 Cannot add or update a child row:
--                 a foreign key constraint fails
-- Reason: department 99 does not exist in the department table, and the
--         FOREIGN KEY only allows values that exist in the parent table.
INSERT INTO doctor (registration_number, doctor_name, specialization, email, department_id)
VALUES ('KMC12000', 'Dr. Test Doctor', 'Surgeon', 'test.doctor@citycare.com', 99);

-- Experiment 2: Patient with an invalid blood group
-- Expected error: 3819 Check constraint 'patient_chk_1' is violated
-- Reason: 'C+' is not in the allowed list (A+, A-, B+, B-, AB+, AB-, O+, O-).
INSERT INTO patient (patient_name, date_of_birth, phone_number, blood_group)
VALUES ('Test Patient', '2000-05-10', '9999999999', 'C+');

-- Experiment 3: Two patients with the same phone number
-- Expected error: 1062 Duplicate entry '9876543210' for key 'patient.phone_number'
-- Reason: phone_number is UNIQUE and 9876543210 already belongs to Arun Kumar.
INSERT INTO patient (patient_name, date_of_birth, phone_number, blood_group)
VALUES ('Duplicate Phone', '1995-07-19', '9876543210', 'A-');

-- Experiment 4: Doctor without providing a name
-- Expected error: 1364 Field 'doctor_name' doesn't have a default value
-- Reason: doctor_name is NOT NULL and has no default, so leaving it out
--         means MySQL has no value to store.
INSERT INTO doctor (registration_number, specialization, email, department_id)
VALUES ('KMC12001', 'Dermatologist', 'no.name@citycare.com', 1);
