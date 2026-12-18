-- Use the desired database
CREATE DATABASE IF NOT EXISTS FunctionsDB;
USE FunctionsDB;

-- Drop tables if they already exist
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Sales;

-- Create Employees table with additional details
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100) NOT NULL,
    EmpDepartment VARCHAR(100) NOT NULL,
    EmpSalary DECIMAL(10,2) NOT NULL,
    HireDate DATE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

-- Insert sample data into Employees
INSERT INTO Employees VALUES
(1, 'John Doe', 'Sales', 55000.00, '2020-05-10', 'johndoe@example.com'),
(2, 'Jane Smith', 'Marketing', 60000.00, '2018-09-23', 'janesmith@example.com'),
(3, 'Michael Johnson', 'IT', 65000.00, '2019-11-15', 'michaelj@example.com'),
(4, 'Emily Davis', 'HR', 50000.00, '2021-07-07', 'emilyd@example.com'),
(5, 'Robert Brown', 'Finance', 72000.00, '2017-03-30', 'robertb@example.com'),
(6, 'Emma Wilson', 'Sales', 59000.00, '2022-02-20', 'emmaw@example.com');

-- STRING FUNCTIONS
SELECT EmpName, UPPER(EmpName) AS UpperName, LOWER(EmpName) AS LowerName FROM Employees;
SELECT EmpName, LENGTH(EmpName) AS NameLength FROM Employees;
SELECT EmpName, SUBSTRING(EmpName, 1, 5) AS ShortName FROM Employees;
SELECT EmpName, CONCAT(EmpName, ' - ', EmpDepartment) AS FullInfo FROM Employees;

-- DATE FUNCTIONS
SELECT EmpName, HireDate, YEAR(HireDate) AS HireYear, MONTHNAME(HireDate) AS HireMonth FROM Employees;
SELECT EmpName, DATEDIFF(CURDATE(), HireDate) / 365 AS YearsWorked FROM Employees;

-- NUMERIC FUNCTIONS
SELECT EmpName, EmpSalary, ROUND(EmpSalary, -3) AS RoundedSalary FROM Employees;
SELECT EmpName, EmpSalary, CEIL(EmpSalary / 1000) * 1000 AS SalaryCeiling FROM Employees;

-- Create Orders table with additional details
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL
);

-- Insert sample data into Orders
INSERT INTO Orders VALUES
(1, 101, '2024-06-24', 150.75),
(2, 102, '2024-06-23', 230.50),
(3, 103, '2024-06-22', 75.25),
(4, 104, '2024-06-21', 420.00),
(5, 105, '2024-06-20', 325.00),
(6, 106, '2024-06-19', 510.00);

-- AGGREGATE FUNCTIONS WITH GROUP BY
SELECT CustomerID, COUNT(OrderID) AS OrderCount, SUM(TotalAmount) AS TotalSpent 
FROM Orders GROUP BY CustomerID;

-- HAVING Clause to filter aggregated data
SELECT CustomerID, SUM(TotalAmount) AS TotalSpent FROM Orders 
GROUP BY CustomerID HAVING TotalSpent > 300;

-- Create Sales table with additional details
CREATE TABLE Sales (
    SaleID INT PRIMARY KEY,
    SaleDate DATE NOT NULL,
    SaleAmount DECIMAL(10,2) NOT NULL
);

-- Insert sample data into Sales
INSERT INTO Sales VALUES
(1, '2024-01-01', 200.00),
(2, '2024-02-15', 500.00),
(3, '2024-03-10', 700.00),
(4, '2024-04-05', 1000.00),
(5, '2024-05-01', 150.00),
(6, '2024-06-10', 950.00);

-- Aggregate functions on Sales table
SELECT SaleDate, SUM(SaleAmount) AS TotalSales FROM Sales GROUP BY SaleDate;
SELECT MIN(SaleAmount) AS MinSale, MAX(SaleAmount) AS MaxSale FROM Sales;
SELECT AVG(SaleAmount) AS AvgSale FROM Sales;

-- CONDITIONAL FUNCTIONS
SELECT EmpName, EmpSalary,
    CASE
        WHEN EmpSalary > 60000 THEN 'High Salary'
        WHEN EmpSalary BETWEEN 50000 AND 60000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS SalaryCategory
FROM Employees;

-- NULL HANDLING FUNCTIONS
SELECT EmpName, IFNULL(EmpDepartment, 'Unknown') AS Department FROM Employees;

-- RANDOM FUNCTION
SELECT EmpName, RAND() AS RandomValue FROM Employees;
