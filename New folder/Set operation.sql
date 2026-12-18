-- MySQL Primary Key, Foreign Key, Clustered and Non-Clustered Index, Partitioning, Materialized & Non-Materialized Views, SQL Clauses, Aggregate Functions, Built-in Functions, Stored Procedures, Set Operations Detailed Example

-- 1. PRIMARY KEY
-- Creating a 'Departments' table with 'dept_id' as the primary key
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

INSERT INTO Departments (dept_id, dept_name) VALUES (1, 'HR');
INSERT INTO Departments (dept_id, dept_name) VALUES (2, 'IT');
-- Violates PRIMARY KEY constraint (duplicate dept_id)
-- INSERT INTO Departments (dept_id, dept_name) VALUES (1, 'Finance'); -- This will fail

-- 2. FOREIGN KEY
-- Creating an 'Employees' table with 'dept_id' as a foreign key referencing 'Departments'
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    dept_id INT,
    salary DECIMAL(10,2),
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO Employees (emp_id, emp_name, dept_id, salary, hire_date) VALUES (101, 'John Doe', 1, 50000.00, '2022-05-01');
INSERT INTO Employees (emp_id, emp_name, dept_id, salary, hire_date) VALUES (102, 'Jane Smith', 2, 60000.00, '2021-07-15');
INSERT INTO Employees (emp_id, emp_name, dept_id, salary, hire_date) VALUES (103, 'Alice Johnson', 1, 70000.00, '2020-10-20');

-- 3. SQL CLAUSES EXAMPLES
-- (Same as before, unchanged)

-- 4. PARTITIONING IN MYSQL
-- (Same as before, unchanged)

-- 5. MATERIALIZED & NON-MATERIALIZED VIEWS
-- (Same as before, unchanged)

-- 6. BULK LOADING DATA FROM FILE
-- (Same as before, unchanged)

-- 7. AGGREGATE FUNCTIONS IN MYSQL
-- (Same as before, unchanged)

-- 8. BUILT-IN FUNCTIONS IN MYSQL
-- (Same as before, unchanged)

-- 9. STORED PROCEDURES IN MYSQL
-- (Same as before, unchanged)

-- 10. SET OPERATIONS IN MYSQL
-- Set operations include UNION, UNION ALL, INTERSECT (not directly supported in MySQL), and EXCEPT (not directly supported in MySQL)

-- Creating Sample Tables
CREATE TABLE Employees_A (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL
);

CREATE TABLE Employees_B (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL
);

-- Inserting Sample Data
INSERT INTO Employees_A VALUES (1, 'John Doe'), (2, 'Jane Smith'), (3, 'Alice Johnson');
INSERT INTO Employees_B VALUES (3, 'Alice Johnson'), (4, 'Bob Brown'), (5, 'Charlie White');

-- UNION: Combines unique records from both tables
SELECT emp_id, emp_name FROM Employees_A
UNION
SELECT emp_id, emp_name FROM Employees_B;

-- UNION ALL: Combines all records including duplicates
SELECT emp_id, emp_name FROM Employees_A
UNION ALL
SELECT emp_id, emp_name FROM Employees_B;

-- INTERSECT Alternative: Find common records (simulating INTERSECT using INNER JOIN)
SELECT a.emp_id, a.emp_name FROM Employees_A a
INNER JOIN Employees_B b ON a.emp_id = b.emp_id;

-- EXCEPT Alternative: Find records in Employees_A that are not in Employees_B
SELECT emp_id, emp_name FROM Employees_A
WHERE emp_id NOT IN (SELECT emp_id FROM Employees_B);

-- EXCEPT Alternative: Find records in Employees_B that are not in Employees_A
SELECT emp_id, emp_name FROM Employees_B
WHERE emp_id NOT IN (SELECT emp_id FROM Employees_A);

-- Final Data Check
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Employees_A;
SELECT * FROM Employees_B;
SELECT * FROM ProjectAssignments;
SELECT * FROM Sales;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Transactions;
