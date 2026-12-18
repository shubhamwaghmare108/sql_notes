-- MySQL Primary Key, Foreign Key, Clustered and Non-Clustered Index, Partitioning, Materialized & Non-Materialized Views, SQL Clauses, Aggregate Functions Detailed Example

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
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO Employees (emp_id, emp_name, dept_id, salary) VALUES (101, 'John Doe', 1, 50000.00);
INSERT INTO Employees (emp_id, emp_name, dept_id, salary) VALUES (102, 'Jane Smith', 2, 60000.00);
INSERT INTO Employees (emp_id, emp_name, dept_id, salary) VALUES (103, 'Alice Johnson', 1, 70000.00);

-- 3. SQL CLAUSES EXAMPLES
-- (Same as before, unchanged)

-- 4. PARTITIONING IN MYSQL
-- (Same as before, unchanged)

-- 5. MATERIALIZED & NON-MATERIALIZED VIEWS
-- (Same as before, unchanged)

-- 6. BULK LOADING DATA FROM FILE
-- (Same as before, unchanged)

-- 7. AGGREGATE FUNCTIONS IN MYSQL
-- Aggregate functions perform calculations on multiple rows and return a single value.

-- 7.1 COUNT() - Count the number of employees
SELECT COUNT(*) AS total_employees FROM Employees;

-- 7.2 SUM() - Sum of all employee salaries
SELECT SUM(salary) AS total_salary FROM Employees;

-- 7.3 AVG() - Average salary of employees
SELECT AVG(salary) AS avg_salary FROM Employees;

-- 7.4 MIN() - Minimum salary in the employees table
SELECT MIN(salary) AS min_salary FROM Employees;

-- 7.5 MAX() - Maximum salary in the employees table
SELECT MAX(salary) AS max_salary FROM Employees;

-- 7.6 GROUP BY with Aggregate Functions - Calculate total salary per department
SELECT dept_id, SUM(salary) AS total_salary_per_dept FROM Employees GROUP BY dept_id;

-- 7.7 HAVING Clause with Aggregate Function - Departments with total salary above 100,000
SELECT dept_id, SUM(salary) AS total_salary_per_dept 
FROM Employees 
GROUP BY dept_id 
HAVING total_salary_per_dept > 100000;

-- 7.8 COUNT DISTINCT - Count distinct department IDs
SELECT COUNT(DISTINCT dept_id) AS distinct_departments FROM Employees;

-- Final Data Check
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM ProjectAssignments;
SELECT * FROM Sales;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Transactions;
