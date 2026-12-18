-- Use the desired database
CREATE DATABASE IF NOT EXISTS PartitionDB;
USE PartitionDB;

-- Drop table if it already exists
DROP TABLE IF EXISTS OrdersPartitioned;

-- Create Orders table with RANGE Partitioning (Partitioning by Order Amount)
CREATE TABLE OrdersPartitioned (
    OrderID INT NOT NULL,
    CustomerID INT NOT NULL,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (OrderID, OrderDate)
)
PARTITION BY RANGE (TotalAmount) (
    PARTITION p1 VALUES LESS THAN (100),
    PARTITION p2 VALUES LESS THAN (500),
    PARTITION p3 VALUES LESS THAN (1000),
    PARTITION p4 VALUES LESS THAN MAXVALUE
);

-- Insert data into partitioned table
INSERT INTO OrdersPartitioned (OrderID, CustomerID, OrderDate, TotalAmount) VALUES
(1, 101, '2024-06-24', 90.00),
(2, 102, '2024-06-23', 250.00),
(3, 103, '2024-06-22', 750.00),
(4, 104, '2024-06-21', 1200.00);

-- Query using partition optimization
SELECT * FROM OrdersPartitioned WHERE TotalAmount < 500;

-- Show partition details
SELECT TABLE_NAME, PARTITION_NAME, TABLE_ROWS 
FROM INFORMATION_SCHEMA.PARTITIONS 
WHERE TABLE_NAME = 'OrdersPartitioned';

-- HASH Partitioning Example (Distributing data evenly across partitions)
DROP TABLE IF EXISTS EmployeePartitioned;
CREATE TABLE EmployeePartitioned (
    EmpID INT NOT NULL,
    EmpName VARCHAR(100) NOT NULL,
    EmpDepartment VARCHAR(100) NOT NULL,
    EmpSalary DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (EmpID)
)
PARTITION BY HASH(EmpID) PARTITIONS 4;

-- Insert data into Hash Partitioned table
INSERT INTO EmployeePartitioned VALUES
(1, 'John Doe', 'Sales', 55000.00),
(2, 'Jane Smith', 'Marketing', 60000.00),
(3, 'Michael Johnson', 'IT', 65000.00),
(4, 'Emily Davis', 'HR', 50000.00);

-- Query to check partitioning effect
SELECT * FROM EmployeePartitioned;

-- List Partitioning Example (Categorizing by department)
DROP TABLE IF EXISTS DepartmentPartitioned;
CREATE TABLE DepartmentPartitioned (
    DeptID INT NOT NULL,
    DeptName VARCHAR(100) NOT NULL,
    PRIMARY KEY (DeptID)
)
PARTITION BY LIST COLUMNS(DeptName) (
    PARTITION p_sales VALUES IN ('Sales'),
    PARTITION p_it VALUES IN ('IT'),
    PARTITION p_hr VALUES IN ('HR'),
    PARTITION p_other VALUES IN ('Finance', 'Marketing')
);

-- Insert data into List Partitioned table
INSERT INTO DepartmentPartitioned VALUES
(1, 'Sales'),
(2, 'IT'),
(3, 'HR'),
(4, 'Marketing');

-- Query for List Partitioned table
SELECT * FROM DepartmentPartitioned WHERE DeptName = 'IT';

-- Show partitions for Department table
SELECT TABLE_NAME, PARTITION_NAME, TABLE_ROWS 
FROM INFORMATION_SCHEMA.PARTITIONS 
WHERE TABLE_NAME = 'DepartmentPartitioned';
