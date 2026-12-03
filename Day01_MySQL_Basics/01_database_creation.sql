/*
--------------------------------------------------
Course  : MySQL Practical
Session : Day 01 - MySQL Basics
Topic   : Database Creation
Purpose : Creates a database named college_db
Author  : Georgekutty Sebastian
Date    : 03-12-2026
--------------------------------------------------
*/

CREATE DATABASE IF NOT EXISTS college_db;

-- Select the database for subsequent operations
USE college_db;

-- Display the currently selected database
SELECT DATABASE();