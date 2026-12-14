-- Setup: Database and tables for the CO2 lab
-- Objective: Create placement_db and the four tables used in Module 2
-- Scenario: College Training and Placement Management System
-- Author: Georgekutty Sebastian (26PMC130)

CREATE DATABASE placement_db;
USE placement_db;

-- Students: one row per student
CREATE TABLE Students (
    StudentID   INT PRIMARY KEY,
    StudentName VARCHAR(60) NOT NULL,
    Gender      VARCHAR(10),
    Department  VARCHAR(30) NOT NULL,
    Semester    INT,
    CGPA        DECIMAL(3,2),
    City        VARCHAR(40),          -- optional, NULL allowed
    CHECK (CGPA BETWEEN 0 AND 10)
);

-- TrainingPrograms: one row per programme (Duration is in days)
CREATE TABLE TrainingPrograms (
    ProgramID   INT PRIMARY KEY,
    ProgramName VARCHAR(60) NOT NULL,
    Trainer     VARCHAR(60),
    Fee         DECIMAL(8,2) CHECK (Fee >= 0),
    Duration    INT
);

-- Registrations: links students to programmes
CREATE TABLE Registrations (
    RegistrationID   INT PRIMARY KEY,
    StudentID        INT NOT NULL,
    ProgramID        INT NOT NULL,
    RegistrationDate DATE NOT NULL,
    Status           VARCHAR(15) NOT NULL DEFAULT 'Registered',
    Score            INT,             -- NULL until the student finishes
    FOREIGN KEY (StudentID) REFERENCES Students(StudentID),
    FOREIGN KEY (ProgramID) REFERENCES TrainingPrograms(ProgramID),
    CHECK (Status IN ('Registered', 'Completed', 'Cancelled')),
    CHECK (Score BETWEEN 0 AND 100)
);

-- ScholarshipStudents: students eligible for scholarship consideration
CREATE TABLE ScholarshipStudents (
    StudentID   INT PRIMARY KEY,
    StudentName VARCHAR(60) NOT NULL,
    Department  VARCHAR(30) NOT NULL,
    CGPA        DECIMAL(3,2)
);

SHOW TABLES;
