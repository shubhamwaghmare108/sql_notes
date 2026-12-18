-- Create the employees table
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    position VARCHAR(50),
    salary DECIMAL(10,2)
);

-- Create the employees_log table
CREATE TABLE employees_log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    name VARCHAR(100),
    action VARCHAR(20),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DELIMITER $$

-- AFTER INSERT Trigger
CREATE TRIGGER after_employee_insert
AFTER INSERT ON employees
FOR EACH ROW
BEGIN
    DECLARE salary_category VARCHAR(20);
    CASE 
        WHEN NEW.salary > 80000 THEN SET salary_category = 'High Salary';
        WHEN NEW.salary BETWEEN 50000 AND 80000 THEN SET salary_category = 'Medium Salary';
        ELSE SET salary_category = 'Low Salary';
    END CASE;
    INSERT INTO employees_log (emp_id, name, action)
    VALUES (NEW.id, NEW.name, CONCAT('INSERTED - ', salary_category));
END $$

-- BEFORE INSERT Trigger
CREATE TRIGGER before_employee_insert
BEFORE INSERT ON employees
FOR EACH ROW
BEGIN
    SET NEW.name = UPPER(NEW.name);
END $$

-- AFTER UPDATE Trigger
CREATE TRIGGER after_employee_update
AFTER UPDATE ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employees_log (emp_id, name, action)
    VALUES (NEW.id, NEW.name, 'UPDATED');
END $$

-- BEFORE UPDATE Trigger
CREATE TRIGGER before_employee_update
BEFORE UPDATE ON employees
FOR EACH ROW
BEGIN
    SET NEW.name = UPPER(NEW.name);
END $$

-- AFTER DELETE Trigger
CREATE TRIGGER after_employee_delete
AFTER DELETE ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employees_log (emp_id, name, action)
    VALUES (OLD.id, OLD.name, 'DELETED');
END $$

-- BEFORE DELETE Trigger
CREATE TRIGGER before_employee_delete
BEFORE DELETE ON employees
FOR EACH ROW
BEGIN
    INSERT INTO employees_log (emp_id, name, action)
    VALUES (OLD.id, OLD.name, 'ABOUT TO DELETE');
END $$

DELIMITER ;

-- Insert sample data
INSERT INTO employees (name, position, salary) 
VALUES ('John Doe', 'Manager', 75000.00),
       ('Jane Smith', 'Developer', 90000.00),
       ('Alice Brown', 'Analyst', 60000.00);

-- Verify the trigger execution
SELECT * FROM employees_log;
