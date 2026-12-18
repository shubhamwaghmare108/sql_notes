-- Use the desired database
CREATE DATABASE IF NOT EXISTS ClausesDB;
USE ClausesDB;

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

-- WHERE Clause (Filtering employees by department)
SELECT * FROM Employees WHERE EmpDepartment = 'Sales';

-- ORDER BY Clause (Sorting employees by salary descending)
SELECT * FROM Employees ORDER BY EmpSalary DESC;

-- LIMIT Clause (Retrieving top 3 highest-paid employees)
SELECT * FROM Employees ORDER BY EmpSalary DESC LIMIT 3;

-- LIKE Clause (Finding employees with 'John' in their name)
SELECT * FROM Employees WHERE EmpName LIKE '%John%';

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

-- GROUP BY Clause (Summing total spending per customer)
SELECT CustomerID, COUNT(OrderID) AS OrderCount, SUM(TotalAmount) AS TotalSpent 
FROM Orders GROUP BY CustomerID;

-- HAVING Clause (Filtering customers who spent more than 300)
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

-- BETWEEN Clause (Finding sales within a date range)
SELECT * FROM Sales WHERE SaleDate BETWEEN '2024-01-01' AND '2024-05-31';

-- IN Clause (Finding sales on specific dates)
SELECT * FROM Sales WHERE SaleDate IN ('2024-01-01', '2024-03-10', '2024-06-10');

-- EXISTS Clause (Checking if there are sales above 500)
SELECT * FROM Sales WHERE EXISTS (SELECT 1 FROM Sales WHERE SaleAmount > 500);

-- DISTINCT Clause (Finding unique employee departments)
SELECT DISTINCT EmpDepartment FROM Employees;

-- CASE Statement (Categorizing employees based on salary levels)
SELECT EmpName, EmpSalary, 
    CASE 
        WHEN EmpSalary > 60000 THEN 'High Salary'
        WHEN EmpSalary BETWEEN 50000 AND 60000 THEN 'Medium Salary'
        ELSE 'Low Salary'
    END AS SalaryCategory
FROM Employees;

-- UNION Clause (Combining data from Employees and Orders tables)
SELECT EmpID AS ID, EmpName AS Name, EmpDepartment AS Category FROM Employees
UNION
SELECT OrderID AS ID, OrderDate AS Name, 'Order' AS Category FROM Orders;

-- Subquery Example (Finding employees earning more than the average salary)
SELECT * FROM Employees WHERE EmpSalary > (SELECT AVG(EmpSalary) FROM Employees);
