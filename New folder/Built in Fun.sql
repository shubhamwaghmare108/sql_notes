-- MySQL Primary Key, Foreign Key, Clustered and Non-Clustered Index, Partitioning, Materialized & Non-Materialized Views, SQL Clauses, Aggregate Functions, Built-in Functions Detailed Example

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
-- MySQL provides various built-in functions for string manipulation, date handling, numeric calculations, and more.

-- 8.1 STRING FUNCTIONS
-- UPPER() - Convert a string to uppercase
SELECT UPPER(emp_name) AS uppercase_name FROM Employees;

-- LOWER() - Convert a string to lowercase
SELECT LOWER(emp_name) AS lowercase_name FROM Employees;

-- CONCAT() - Concatenate two or more strings
SELECT CONCAT(emp_name, ' - ', dept_id) AS employee_details FROM Employees;

-- LENGTH() - Get the length of a string
SELECT emp_name, LENGTH(emp_name) AS name_length FROM Employees;

-- SUBSTRING() - Extract a part of a string
SELECT emp_name, SUBSTRING(emp_name, 1, 3) AS short_name FROM Employees;

-- 8.2 DATE FUNCTIONS
-- CURDATE() - Get the current date
SELECT CURDATE() AS today_date;

-- DATEDIFF() - Get the difference between two dates
SELECT emp_name, DATEDIFF(CURDATE(), hire_date) AS days_worked FROM Employees;

-- YEAR() - Extract the year from a date
SELECT emp_name, YEAR(hire_date) AS hire_year FROM Employees;

-- DATE_FORMAT() - Format a date
SELECT emp_name, DATE_FORMAT(hire_date, '%M %d, %Y') AS formatted_date FROM Employees;

-- 8.3 NUMERIC FUNCTIONS
-- ROUND() - Round a number to a specified number of decimal places
SELECT emp_name, salary, ROUND(salary, 0) AS rounded_salary FROM Employees;

-- CEIL() - Round a number up to the nearest integer
SELECT salary, CEIL(salary) AS rounded_up FROM Employees;

-- FLOOR() - Round a number down to the nearest integer
SELECT salary, FLOOR(salary) AS rounded_down FROM Employees;

-- MOD() - Find the remainder of division
SELECT emp_id, MOD(emp_id, 2) AS remainder FROM Employees;

-- 8.4 CONTROL FLOW FUNCTIONS
-- IF() - Simple conditional logic
SELECT emp_name, salary, IF(salary > 55000, 'High Salary', 'Low Salary') AS salary_category FROM Employees;

-- CASE - Complex conditional logic
SELECT emp_name, salary,
    CASE
        WHEN salary > 70000 THEN 'Very High'
        WHEN salary BETWEEN 50000 AND 70000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_level
FROM Employees;

-- Final Data Check
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM ProjectAssignments;
SELECT * FROM Sales;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Transactions;
