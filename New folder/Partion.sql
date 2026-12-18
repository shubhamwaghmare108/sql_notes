-- MySQL Primary Key, Foreign Key, Clustered and Non-Clustered Index, Partitioning Detailed Example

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

-- 4.2 LIST PARTITIONING
CREATE TABLE Customers (
    customer_id INT NOT NULL,
    customer_name VARCHAR(100),
    country VARCHAR(50),
    PRIMARY KEY (customer_id, country)
)
PARTITION BY LIST COLUMNS (country) (
    PARTITION p_usa VALUES IN ('USA'),
    PARTITION p_uk VALUES IN ('UK'),
    PARTITION p_india VALUES IN ('India'),
    PARTITION p_other VALUES IN (DEFAULT)
);

-- Inserting data into Customers table
INSERT INTO Customers (customer_id, customer_name, country) VALUES (1, 'Alice', 'USA');
INSERT INTO Customers (customer_id, customer_name, country) VALUES (2, 'Bob', 'UK');

-- 4.3 HASH PARTITIONING
CREATE TABLE Orders (
    order_id INT NOT NULL,
    customer_id INT NOT NULL,
    order_amount DECIMAL(10,2),
    PRIMARY KEY (order_id)
)
PARTITION BY HASH (customer_id)
PARTITIONS 4;

-- Inserting data into Orders table
INSERT INTO Orders (order_id, customer_id, order_amount) VALUES (1, 101, 250.00);
INSERT INTO Orders (order_id, customer_id, order_amount) VALUES (2, 102, 300.00);

-- 4.4 KEY PARTITIONING
CREATE TABLE Transactions (
    txn_id INT NOT NULL,
    user_id INT NOT NULL,
    txn_amount DECIMAL(10,2),
    PRIMARY KEY (txn_id, user_id)
)
PARTITION BY KEY(user_id)
PARTITIONS 3;

-- Inserting data into Transactions table
INSERT INTO Transactions (txn_id, user_id, txn_amount) VALUES (1, 201, 500.00);
INSERT INTO Transactions (txn_id, user_id, txn_amount) VALUES (2, 202, 600.00);

-- 5. BULK LOADING DATA FROM FILE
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
