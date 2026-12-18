-- Use the desired database
CREATE DATABASE IF NOT EXISTS AggregateDB;
USE AggregateDB;

-- Drop tables if they already exist
DROP TABLE IF EXISTS Employees;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Sales;

-- Create Employees table
CREATE TABLE Employees (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(100) NOT NULL,
    EmpDepartment VARCHAR(100) NOT NULL,
    EmpSalary DECIMAL(10,2) NOT NULL
);

-- Insert sample data into Employees
INSERT INTO Employees VALUES
(1, 'John Doe', 'Sales', 55000.00),
(2, 'Jane Smith', 'Marketing', 60000.00),
(3, 'Michael Johnson', 'IT', 65000.00),
(4, 'Emily Davis', 'HR', 50000.00),
(5, 'Robert Brown', 'Finance', 72000.00),
(6, 'Emma Wilson', 'Sales', 59000.00);

-- COUNT: Counting total employees
SELECT COUNT(*) AS TotalEmployees FROM Employees;

-- SUM: Total salary expenditure
SELECT SUM(EmpSalary) AS TotalSalary FROM Employees;

-- AVG: Average salary of employees
SELECT AVG(EmpSalary) AS AverageSalary FROM Employees;

-- MIN: Finding the lowest salary
SELECT MIN(EmpSalary) AS LowestSalary FROM Employees;

-- MAX: Finding the highest salary
SELECT MAX(EmpSalary) AS HighestSalary FROM Employees;

-- Create Orders table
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

-- Aggregate functions with GROUP BY (Total spent per customer)
SELECT CustomerID, COUNT(OrderID) AS OrderCount, SUM(TotalAmount) AS TotalSpent 
FROM Orders GROUP BY CustomerID;

-- HAVING Clause: Filtering customers who spent more than 300
SELECT CustomerID, SUM(TotalAmount) AS TotalSpent FROM Orders 
GROUP BY CustomerID HAVING TotalSpent > 300;

-- Create Sales table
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

-- Aggregate functions with date filtering
SELECT SaleDate, SUM(SaleAmount) AS TotalSales FROM Sales GROUP BY SaleDate;

-- Finding the highest and lowest sales
SELECT MIN(SaleAmount) AS MinSale, MAX(SaleAmount) AS MaxSale FROM Sales;

-- Finding the average sale amount
SELECT AVG(SaleAmount) AS AvgSale FROM Sales;
