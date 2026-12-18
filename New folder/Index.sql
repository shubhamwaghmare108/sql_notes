-- MySQL Primary Key, Foreign Key, and Index Detailed Example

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

-- 3. FOREIGN KEY CONSTRAINT ENFORCEMENT
-- ON DELETE CASCADE Example: Deleting a department should delete all its employees
-- DELETE FROM Departments WHERE dept_id = 1; -- This will also delete employee John Doe

-- ON UPDATE CASCADE Example: Updating a department ID should update related employees
-- UPDATE Departments SET dept_id = 3 WHERE dept_id = 2; -- This will update Jane Smith's dept_id to 3

-- 4. COMPOSITE PRIMARY KEY with FOREIGN KEY
-- Creating a 'ProjectAssignments' table with composite primary key
CREATE TABLE ProjectAssignments (
    emp_id INT,
    project_id INT,
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id) ON DELETE CASCADE
);

INSERT INTO ProjectAssignments (emp_id, project_id) VALUES (101, 501);
INSERT INTO ProjectAssignments (emp_id, project_id) VALUES (102, 502);
-- Violates COMPOSITE PRIMARY KEY constraint (duplicate emp_id and project_id combination)
-- INSERT INTO ProjectAssignments (emp_id, project_id) VALUES (101, 501); -- This will fail

-- 5. CHECKING FOREIGN KEY ENFORCEMENT
-- Deleting an employee should delete their project assignments
-- DELETE FROM Employees WHERE emp_id = 101; -- This will also delete assignments for emp_id 101

-- 6. INDEX USAGE
-- Creating an index on Employees table for fast search on emp_name
CREATE INDEX idx_emp_name ON Employees(emp_name);

-- Creating a unique index on Departments to prevent duplicate dept_name
CREATE UNIQUE INDEX idx_dept_name ON Departments(dept_name);

-- Creating a composite index for optimized queries on ProjectAssignments
CREATE INDEX idx_project_assignment ON ProjectAssignments(emp_id, project_id);

-- 7. INDEX TESTING
-- Using EXPLAIN to check how the index is used
EXPLAIN SELECT * FROM Employees WHERE emp_name = 'John Doe';
EXPLAIN SELECT * FROM Departments WHERE dept_name = 'HR';
EXPLAIN SELECT * FROM ProjectAssignments WHERE emp_id = 101 AND project_id = 501;

-- Final Data Check
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM ProjectAssignments;

-- MySQL Primary Key, Foreign Key, Clustered and Non-Clustered Index Detailed Example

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

-- 3. FOREIGN KEY CONSTRAINT ENFORCEMENT
-- ON DELETE CASCADE Example: Deleting a department should delete all its employees
-- DELETE FROM Departments WHERE dept_id = 1; -- This will also delete employee John Doe

-- ON UPDATE CASCADE Example: Updating a department ID should update related employees
-- UPDATE Departments SET dept_id = 3 WHERE dept_id = 2; -- This will update Jane Smith's dept_id to 3

-- 4. COMPOSITE PRIMARY KEY with FOREIGN KEY
-- Creating a 'ProjectAssignments' table with composite primary key
CREATE TABLE ProjectAssignments (
    emp_id INT,
    project_id INT,
    PRIMARY KEY (emp_id, project_id),
    FOREIGN KEY (emp_id) REFERENCES Employees(emp_id) ON DELETE CASCADE
);

INSERT INTO ProjectAssignments (emp_id, project_id) VALUES (101, 501);
INSERT INTO ProjectAssignments (emp_id, project_id) VALUES (102, 502);
-- Violates COMPOSITE PRIMARY KEY constraint (duplicate emp_id and project_id combination)
-- INSERT INTO ProjectAssignments (emp_id, project_id) VALUES (101, 501); -- This will fail

-- 5. CHECKING FOREIGN KEY ENFORCEMENT
-- Deleting an employee should delete their project assignments
-- DELETE FROM Employees WHERE emp_id = 101; -- This will also delete assignments for emp_id 101

-- 6. INDEX USAGE
-- Creating an index on Employees table for fast search on emp_name
CREATE INDEX idx_emp_name ON Employees(emp_name);

-- Creating a unique index on Departments to prevent duplicate dept_name
CREATE UNIQUE INDEX idx_dept_name ON Departments(dept_name);

-- Creating a composite index for optimized queries on ProjectAssignments
CREATE INDEX idx_project_assignment ON ProjectAssignments(emp_id, project_id);

-- 7. CLUSTERED INDEX
-- In MySQL, the PRIMARY KEY itself is a clustered index automatically
-- This means that the rows are physically stored in the order of the PRIMARY KEY
-- No separate command needed as MySQL automatically creates a clustered index

-- 8. NON-CLUSTERED INDEX
-- Creating a non-clustered index on emp_name
CREATE INDEX idx_nonclustered_emp_name ON Employees(emp_name);

-- Non-clustered indexes improve search performance without changing the physical order of the data
-- Using EXPLAIN to check how the index is used
EXPLAIN SELECT * FROM Employees WHERE emp_name = 'John Doe';
EXPLAIN SELECT * FROM Departments WHERE dept_name = 'HR';
EXPLAIN SELECT * FROM ProjectAssignments WHERE emp_id = 101 AND project_id = 501;

-- Final Data Check
SELECT * FROM Departments;
SELECT * FROM Employees;
SELECT * FROM ProjectAssignments;

