-- MySQL Primary Key, Foreign Key, Clustered and Non-Clustered Index, Partitioning, Materialized & Non-Materialized Views, SQL Clauses Detailed Example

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
    FOREIGN KEY (dept_id) REFERENCES Departments(dept_id) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO Employees (emp_id, emp_name, dept_id) VALUES (101, 'John Doe', 1);
INSERT INTO Employees (emp_id, emp_name, dept_id) VALUES (102, 'Jane Smith', 2);
-- Violates FOREIGN KEY constraint (dept_id does not exist in Departments table)
-- INSERT INTO Employees (emp_id, emp_name, dept_id) VALUES (103, 'Bob White', 5); -- This will fail

-- 3. SQL CLAUSES EXAMPLES
-- 3.1 WHERE Clause
SELECT * FROM Employees WHERE dept_id = 1;

-- 3.2 ORDER BY Clause
SELECT * FROM Employees ORDER BY emp_name ASC;

-- 3.3 GROUP BY Clause
SELECT dept_id, COUNT(*) AS total_employees FROM Employees GROUP BY dept_id;

-- 3.4 HAVING Clause
SELECT dept_id, COUNT(*) AS total_employees FROM Employees GROUP BY dept_id HAVING total_employees > 1;

-- 3.5 JOIN Clause (INNER JOIN)
SELECT e.emp_id, e.emp_name, d.dept_name FROM Employees e INNER JOIN Departments d ON e.dept_id = d.dept_id;

-- 3.6 LEFT JOIN Clause
SELECT e.emp_id, e.emp_name, d.dept_name FROM Employees e LEFT JOIN Departments d ON e.dept_id = d.dept_id;

-- 3.7 RIGHT JOIN Clause
SELECT e.emp_id, e.emp_name, d.dept_name FROM Employees e RIGHT JOIN Departments d ON e.dept_id = d.dept_id;

-- 3.8 LIMIT Clause
SELECT * FROM Employees LIMIT 2;

-- 3.9 UNION Clause
SELECT emp_id, emp_name FROM Employees WHERE dept_id = 1
UNION
SELECT emp_id, emp_name FROM Employees WHERE dept_id = 2;

-- 3.10 EXISTS Clause
SELECT emp_id, emp_name FROM Employees WHERE EXISTS (SELECT 1 FROM Departments WHERE dept_id = Employees.dept_id);

-- 4. PARTITIONING IN MYSQL
-- 4.1 RANGE PARTITIONING
CREATE TABLE Sales (
    sale_id INT NOT NULL,
    sale_date DATE NOT NULL,
    amount DECIMAL(10,2),
    PRIMARY KEY (sale_id, sale_date)
)
PARTITION BY RANGE (YEAR(sale_date)) (
    PARTITION p1 VALUES LESS THAN (2022),
    PARTITION p2 VALUES LESS THAN (2023),
    PARTITION p3 VALUES LESS THAN (2024),
    PARTITION p4 VALUES LESS THAN (MAXVALUE)
);

-- Inserting data into Sales table
INSERT INTO Sales (sale_id, sale_date, amount) VALUES (1, '2021-05-10', 500.00);
INSERT INTO Sales (sale_id, sale_date, amount) VALUES (2, '2022-08-15', 1000.00);

-- 5. MATERIALIZED & NON-MATERIALIZED VIEWS
-- 5.1 NON-MATERIALIZED VIEW (Standard View)
-- A standard view does not store data; it dynamically fetches from base tables
CREATE VIEW EmployeeDetails AS
SELECT e.emp_id, e.emp_name, d.dept_name
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id;

-- Fetch data from view
SELECT * FROM EmployeeDetails;

-- 5.2 MATERIALIZED VIEW (Using Table as MySQL does not support built-in Materialized Views)
-- A materialized view is simulated using a table that stores query results
CREATE TABLE Materialized_EmployeeDetails AS
SELECT e.emp_id, e.emp_name, d.dept_name
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id;

-- To refresh the materialized view (update data)
TRUNCATE TABLE Materialized_EmployeeDetails;
INSERT INTO Materialized_EmployeeDetails
SELECT e.emp_id, e.emp_name, d.dept_name
FROM Employees e
JOIN Departments d ON e.dept_id = d.dept_id;

-- Fetch data from materialized view
SELECT * FROM Materialized_EmployeeDetails;

-- 6. BULK LOADING DATA FROM FILE
-- Assuming we have a CSV file named 'employees.csv' with data in the format: emp_id,emp_name,dept_id
-- Enable secure file loading in MySQL if necessary: SET GLOBAL local_infile = 1;

-- Load data into Employees table
LOAD DATA LOCAL INFILE '/path/to/employees.csv'
INTO TABLE Employees
FIELDS TERMINATED BY ','
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(emp_id, emp_name, dept_id);

-- Verify Bulk Loaded Data
SELECT * FROM Employees;

-- Final Data Check
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM ProjectAssignments;
SELECT * FROM Sales;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Transactions;
