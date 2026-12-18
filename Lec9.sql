-- Use the desired database
CREATE DATABASE IF NOT EXISTS ViewDB;
USE ViewDB;

-- Drop tables and views if they already exist
DROP VIEW IF EXISTS EmployeeView;
DROP VIEW IF EXISTS OrderSummaryView;
DROP VIEW IF EXISTS SalesReportView;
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
(4, 'Emily Davis', 'HR', 50000.00);

-- Simple View (Selecting only specific columns from Employees table)
CREATE VIEW EmployeeView AS
SELECT EmpID, EmpName, EmpDepartment FROM Employees;

-- Querying the view
SELECT * FROM EmployeeView;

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
(4, 104, '2024-06-21', 420.00);

-- Complex View (Aggregating data for order summary)
CREATE VIEW OrderSummaryView AS
SELECT CustomerID, COUNT(OrderID) AS OrderCount, SUM(TotalAmount) AS TotalSpent
FROM Orders
GROUP BY CustomerID;

-- Querying the complex view
SELECT * FROM OrderSummaryView;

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
(4, '2024-04-05', 1000.00);

-- Indexed View (Materialized View in databases that support it)
CREATE VIEW SalesReportView AS
SELECT SaleDate, SUM(SaleAmount) AS TotalSales
FROM Sales
GROUP BY SaleDate;

-- Querying the indexed view
SELECT * FROM SalesReportView;

-- Updating Data through View (Only works for updatable views)
UPDATE EmployeeView SET EmpDepartment = 'Finance' WHERE EmpID = 1;

-- Dropping a view if no longer needed
DROP VIEW IF EXISTS EmployeeView;
