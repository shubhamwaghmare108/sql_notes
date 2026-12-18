-- Use the desired database
CREATE DATABASE IF NOT EXISTS IndexDB;
USE IndexDB;

-- Drop tables if they already exist to avoid duplication
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS CourseIndex;

-- Create Employees table with Primary Key and Indexes
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100) NOT NULL,
    EmpDepartment VARCHAR(100) NOT NULL,
    EmpSalary DECIMAL(10,2) NOT NULL,
    INDEX idx_emp_name (EmpName), -- Index on employee name for faster searches
    INDEX idx_emp_department (EmpDepartment) -- Index on department to optimize filtering
);

-- Insert sample data into Employees
INSERT INTO Employees (EmpID, EmpName, EmpDepartment, EmpSalary) VALUES
(1, 'John Doe', 'Sales', 55000.00),
(2, 'Jane Smith', 'Marketing', 60000.00),
(3, 'Michael Johnson', 'IT', 65000.00),
(4, 'Emily Davis', 'HR', 50000.00);

-- Query using Index
SELECT * FROM Employees WHERE EmpName = 'John Doe';

-- Show indexes on Employees table
SHOW INDEX FROM Employees;

-- Create Orders table with an index on multiple columns (Composite Index)
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    INDEX idx_customer_order_date (CustomerID, OrderDate) -- Composite index to optimize filtering by customer and date
);

-- Insert sample data into Orders
INSERT INTO Orders (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(1, 101, '2024-06-24', 150.75),
(2, 102, '2024-06-23', 230.50);

-- Optimized query using Composite Index
SELECT * FROM Orders WHERE CustomerID = 101 AND OrderDate = '2024-06-24';

-- Show indexes on Orders table
SHOW INDEX FROM Orders;

-- Create Courses table with an Index
CREATE TABLE Courses (
    CourseID INT PRIMARY KEY,
    CourseName VARCHAR(50) NOT NULL,
    CourseDesc VARCHAR(100),
    CourseTag VARCHAR(50),
    INDEX idx_course_name (CourseName) -- Index on course name to improve lookup
);

-- Insert sample data into Courses
INSERT INTO Courses VALUES
(101, 'FSDA', 'Full Stack Data Analytics', 'Analytics'),
(102, 'FSDS', 'Full Stack Data Science', 'Data Science');

-- Query using index
SELECT * FROM Courses WHERE CourseName = 'FSDA';

-- Show indexes on Courses table
SHOW INDEX FROM Courses;

-- Alter Course Table to Add Index on Course Description
ALTER TABLE Courses ADD INDEX idx_course_desc (CourseDesc);

-- Show indexes after modification
SHOW INDEX FROM Courses;
