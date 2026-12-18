-- Use the desired database
CREATE DATABASE IF NOT EXISTS FunctionsDB;
USE FunctionsDB;

-- Drop tables if they already exist
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Sales;
DROP PROCEDURE IF EXISTS GetEmployeeDetails;
DROP PROCEDURE IF EXISTS GetTotalSalesByDate;
DROP PROCEDURE IF EXISTS AddNewEmployee;

-- Create Employees table with additional details
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY AUTO_INCREMENT,
    EmpName VARCHAR(100) NOT NULL,
    EmpDepartment VARCHAR(100) NOT NULL,
    EmpSalary DECIMAL(10,2) NOT NULL,
    HireDate DATE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- Insert sample data into Employees
INSERT INTO Employees (EmpName, EmpDepartment, EmpSalary, HireDate, Email) VALUES
('John Doe', 'Sales', 55000.00, '2020-05-10', 'johndoe@example.com'),
('Jane Smith', 'Marketing', 60000.00, '2018-09-23', 'janesmith@example.com'),
('Michael Johnson', 'IT', 65000.00, '2019-11-15', 'michaelj@example.com'),
('Emily Davis', 'HR', 50000.00, '2021-07-07', 'emilyd@example.com'),
('Robert Brown', 'Finance', 72000.00, '2017-03-30', 'robertb@example.com'),
('Emma Wilson', 'Sales', 59000.00, '2022-02-20', 'emmaw@example.com');

-- STRING FUNCTIONS
SELECT EmpName, UPPER(EmpName) AS UpperName, LOWER(EmpName) AS LowerName FROM Employees;
SELECT EmpName, LENGTH(EmpName) AS NameLength FROM Employees;
SELECT EmpName, SUBSTRING(EmpName, 1, 5) AS ShortName FROM Employees;
SELECT EmpName, CONCAT(EmpName, ' - ', EmpDepartment) AS FullInfo FROM Employees;

-- STORED PROCEDURE: Get Employee Details by Department
DELIMITER //
CREATE PROCEDURE GetEmployeeDetails(IN dept VARCHAR(100))
BEGIN
    SELECT * FROM Employees WHERE EmpDepartment = dept;
END //
DELIMITER ;

-- Call the procedure
CALL GetEmployeeDetails('Sales');

-- Create Orders table with additional details
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY AUTO_INCREMENT,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL
);

-- Insert sample data into Orders
INSERT INTO Orders (CustomerID, OrderDate, TotalAmount) VALUES
(101, '2024-06-24', 150.75),
(102, '2024-06-23', 230.50),
(103, '2024-06-22', 75.25),
(104, '2024-06-21', 420.00),
(105, '2024-06-20', 325.00),
(106, '2024-06-19', 510.00);

-- STORED PROCEDURE: Get Total Sales for a Specific Date
DELIMITER //
CREATE PROCEDURE GetTotalSalesByDate(IN targetDate DATE)
BEGIN
    SELECT SUM(TotalAmount) AS TotalSales FROM Orders WHERE OrderDate = targetDate;
END //
DELIMITER ;

-- Call the procedure
CALL GetTotalSalesByDate('2024-06-24');

-- STORED PROCEDURE: Add a New Employee
DELIMITER //
CREATE PROCEDURE AddNewEmployee(
    IN empName VARCHAR(100),
    IN empDept VARCHAR(100),
    IN empSalary DECIMAL(10,2),
    IN hireDate DATE,
    IN email VARCHAR(100)
)
BEGIN
    INSERT INTO Employees (EmpName, EmpDepartment, EmpSalary, HireDate, Email) 
    VALUES (empName, empDept, empSalary, hireDate, email);
END //
DELIMITER ;

-- Call the procedure to add a new employee
CALL AddNewEmployee('Alice Green', 'IT', 68000.00, '2023-05-15', 'aliceg@example.com');

-- Display all employees to confirm new insertion
SELECT * FROM Employees;
