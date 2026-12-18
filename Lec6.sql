-- Use the desired database
CREATE DATABASE IF NOT EXISTS BulkLoadDB;
USE BulkLoadDB;

-- Drop tables if they already exist to avoid duplication
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Courses;

-- Create Employees table with optimized structure for bulk loading
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100) NOT NULL,
    EmpDepartment VARCHAR(100) NOT NULL,
    EmpSalary DECIMAL(10,2) NOT NULL,
    INDEX idx_emp_name (EmpName), -- Index for faster name searches
    INDEX idx_emp_department (EmpDepartment) -- Index for filtering by department
);

-- Bulk Insert using INSERT for multiple rows at once (efficient method)
INSERT INTO Employees (EmpID, EmpName, EmpDepartment, EmpSalary) VALUES
(1, 'John Doe', 'Sales', 55000.00),
(2, 'Jane Smith', 'Marketing', 60000.00),
(3, 'Michael Johnson', 'IT', 65000.00),
(4, 'Emily Davis', 'HR', 50000.00),
(5, 'David Brown', 'Finance', 70000.00),
(6, 'Jessica Wilson', 'Sales', 58000.00);

-- Using LOAD DATA INFILE for high-speed bulk loading (Ensure secure file privileges are set)
-- LOAD DATA INFILE '/path/to/employees.csv' INTO TABLE Employees
-- FIELDS TERMINATED BY ',' LINES TERMINATED BY '\n'
-- (EmpID, EmpName, EmpDepartment, EmpSalary);

-- Show indexes on Employees table
SHOW INDEX FROM Employees;

-- Create Orders table with an index for bulk retrieval
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    INDEX idx_customer_order_date (CustomerID, OrderDate) -- Composite index for efficient querying
);

-- Bulk Insert into Orders table
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(1, 101, '2024-06-24', 150.75),
(2, 102, '2024-06-23', 230.50),
(3, 103, '2024-06-22', 75.25),
(4, 104, '2024-06-21', 420.00);

-- Query using index for optimized retrieval
SELECT * FROM Orders WHERE CustomerID = 101 AND OrderDate = '2024-06-24';

-- Show indexes on Orders table
SHOW INDEX FROM Orders;

-- Create Courses table with Indexes for bulk loading optimization
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    CourseDesc VARCHAR(100),
    CourseTag VARCHAR(50),
    INDEX idx_course_name (CourseName), -- Index for quick course lookups
    INDEX idx_course_desc (CourseDesc) -- Additional index for descriptions
);

-- Bulk Insert into Courses table
INSERT INTO Courses VALUES
(101, 'FSDA', 'Full Stack Data Analytics', 'Analytics'),
(102, 'FSDS', 'Full Stack Data Science', 'Data Science'),
(103, 'Big Data', 'Full Stack Big Data', 'BD');

-- Show indexes on Courses table
SHOW INDEX FROM Courses;

-- Optimize bulk load performance by disabling indexes temporarily
ALTER TABLE Employees DISABLE KEYS;
ALTER TABLE Orders DISABLE KEYS;
ALTER TABLE Courses DISABLE KEYS;

-- Enable indexes after bulk load for faster indexing
ALTER TABLE Employees ENABLE KEYS;
ALTER TABLE Orders ENABLE KEYS;
ALTER TABLE Courses ENABLE KEYS;

-- Display inserted data
SELECT * FROM Employees;
SELECT * FROM Orders;
SELECT * FROM Courses;
