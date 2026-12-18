-- MySQL Primary Key, Foreign Key, Clustered and Non-Clustered Index, Partitioning, Materialized & Non-Materialized Views, SQL Clauses, Aggregate Functions, Built-in Functions, Stored Procedures Detailed Example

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
-- Stored procedures allow executing a set of SQL statements with parameters.

-- 9.1 Creating a Stored Procedure with IN and OUT Parameters
DELIMITER //
CREATE PROCEDURE GetEmployeeSalary(IN empID INT, OUT empSalary DECIMAL(10,2))
BEGIN
    SELECT salary INTO empSalary FROM Employees WHERE emp_id = empID;
END //
DELIMITER ;

-- 9.2 Calling the Stored Procedure
CALL GetEmployeeSalary(101, @salary);
SELECT @salary AS EmployeeSalary;

-- 9.3 Creating a Stored Procedure with INOUT Parameter (Modifying Input Value)
DELIMITER //
CREATE PROCEDURE IncreaseSalary(INOUT empID INT, IN percentage FLOAT)
BEGIN
    UPDATE Employees
    SET salary = salary + (salary * (percentage / 100))
    WHERE emp_id = empID;
END //
DELIMITER ;

-- 9.4 Calling the Stored Procedure to Increase Salary by 10%
SET @empID = 101;
CALL IncreaseSalary(@empID, 10);
SELECT * FROM Employees WHERE emp_id = @empID;

-- Final Data Check
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM ProjectAssignments;
SELECT * FROM Sales;
SELECT * FROM Customers;
SELECT * FROM Orders;
SELECT * FROM Transactions;
