-- MySQL Primary Key, Foreign Key, Clustered and Non-Clustered Index, Partitioning, Materialized & Non-Materialized Views, SQL Clauses, Aggregate Functions, Built-in Functions, Stored Procedures, Set Operations, Joins Detailed Example

-- 1. PRIMARY KEY
-- Creating a 'Departments' table with 'dept_id' as the primary key
CREATE TABLE Departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

INSERT INTO Departments (dept_id, dept_name) VALUES (1, 'HR');
INSERT INTO Departments (dept_id, dept_name) VALUES (2, 'IT');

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
-- (Same as before, unchanged)

-- 11. JOINS IN MYSQL
-- Creating 'Projects' Table
CREATE TABLE Projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id)
);

INSERT INTO Projects (project_id, project_name, dept_id) VALUES (1, 'AI Research', 1);
INSERT INTO Projects (project_id, project_name, dept_id) VALUES (2, 'Cloud Development', 2);
INSERT INTO Projects (project_id, project_name, dept_id) VALUES (3, 'Data Analytics', 1);

-- INNER JOIN: Get employees along with their department names
SELECT e.emp_id, e.emp_name, d.dept_name
FROM Employees e
INNER JOIN Departments d ON e.dept_id = d.dept_id;

-- LEFT JOIN: Get all employees with department info, even if department is missing
SELECT e.emp_id, e.emp_name, d.dept_name
FROM Employees e
LEFT JOIN Departments d ON e.dept_id = d.dept_id;

-- RIGHT JOIN: Get all departments with employees, even if no employees exist in a department
SELECT e.emp_id, e.emp_name, d.dept_name
FROM Employees e
RIGHT JOIN Departments d ON e.dept_id = d.dept_id;

-- FULL OUTER JOIN Alternative (MySQL does not support FULL OUTER JOIN directly)
SELECT e.emp_id, e.emp_name, d.dept_name
FROM Employees e
LEFT JOIN Departments d ON e.dept_id = d.dept_id
UNION
SELECT e.emp_id, e.emp_name, d.dept_name
FROM Employees e
RIGHT JOIN Departments d ON e.dept_id = d.dept_id;

-- CROSS JOIN: Generate combinations of employees and projects
SELECT e.emp_name, p.project_name
FROM Employees e
CROSS JOIN Projects p;

-- Final Data Check
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM Projects;
SELECT * FROM Employees_A;
SELECT * FROM Employees_B;
SELECT * FROM ProjectAssignments;
SELECT * FROM Sales;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Transactions;
