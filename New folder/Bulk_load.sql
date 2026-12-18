CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100) NOT NULL,
    dept_id INT);

-- BULK LOADING DATA FROM FILE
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
