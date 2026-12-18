-- Creating a database (if it doesn't exist)
CREATE DATABASE IF NOT EXISTS class11;

-- Selecting the database to use
USE class11;

-- Creating a table for students
CREATE TABLE IF NOT EXISTS students (
    sr INT,  -- Serial number
    `name` VARCHAR(30),  -- Student name
    address VARCHAR(30)  -- Address
);

-- Inserting sample data into the students table
INSERT INTO students VALUES (1, 'Sagar', 'Nagpur');
INSERT INTO students VALUES (2, 'Shubham', NULL);
INSERT INTO students (sr, `name`) VALUES (3, 'Amit');  -- Address will be NULL
INSERT INTO students VALUES (4, NULL, 'Warhda');  -- Name is NULL

-- Inserting multiple rows at once
INSERT INTO students VALUES 
    (5, 'Rahul', 'Nagpur'),
    (6, 'Sneha', 'Pune'),
    (7, 'Vikas', 'Mumbai');

-- Altering table: Adding a new column for contact number
ALTER TABLE students ADD COLUMN contact BIGINT;

-- Inserting data with the new column
INSERT INTO students VALUES (8, 'Priya', 'Delhi', 9876543210);

-- Modifying an existing column type (increasing size for larger numbers)
ALTER TABLE students MODIFY COLUMN contact BIGINT;

-- Adding a new column 'dob' after 'name'
ALTER TABLE students ADD COLUMN dob DATE AFTER name;

-- Adding 'rollno' as the first column
ALTER TABLE students ADD COLUMN rollno INT FIRST;

-- Updating specific records
UPDATE students SET rollno = 1202 WHERE sr = 1;
UPDATE students SET rollno = 1203 WHERE address = 'Warhda';

-- Enabling updates on tables with safe mode enabled
SET SQL_SAFE_UPDATES = 0;

-- Removing unnecessary column 'sr'
ALTER TABLE students DROP COLUMN sr;

-- Deleting records where roll number is NULL
DELETE FROM students WHERE rollno IS NULL;

-- Removing all records from the table (without deleting the structure)
TRUNCATE TABLE students;

-- Dropping the table completely (use with caution)
-- DROP TABLE students;
