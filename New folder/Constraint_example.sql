-- MySQL Constraints Example Statements with Sample Data and Constraint Enforcement

-- 1. NOT NULL
CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL
);
INSERT INTO employees (id, name, salary) VALUES (1, 'John Doe', 50000.00);
INSERT INTO employees (id, name, salary) VALUES (2, 'Jane Smith', 60000.00);
-- Violates NOT NULL constraint
-- INSERT INTO employees (id, name, salary) VALUES (3, NULL, 55000.00); -- This will fail

-- 2. UNIQUE
CREATE TABLE users (
    id INT PRIMARY KEY,
    email VARCHAR(100) UNIQUE
);
INSERT INTO users (id, email) VALUES (1, 'user1@example.com');
INSERT INTO users (id, email) VALUES (2, 'user2@example.com');
-- Violates UNIQUE constraint
-- INSERT INTO users (id, email) VALUES (3, 'user1@example.com'); -- This will fail

-- 3. PRIMARY KEY
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);
INSERT INTO students (student_id, name) VALUES (101, 'Alice Brown');
INSERT INTO students (student_id, name) VALUES (102, 'Bob White');
-- Violates PRIMARY KEY constraint (duplicate student_id)
-- INSERT INTO students (student_id, name) VALUES (101, 'Charlie Green'); -- This will fail

-- 4. FOREIGN KEY
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    user_id INT,
    FOREIGN KEY (user_id) REFERENCES users(id)
);
INSERT INTO orders (order_id, user_id) VALUES (1001, 1);
INSERT INTO orders (order_id, user_id) VALUES (1002, 2);
-- Violates FOREIGN KEY constraint (user_id does not exist in users table)
-- INSERT INTO orders (order_id, user_id) VALUES (1003, 99); -- This will fail

-- 5. CHECK (Supported from MySQL 8.0.16)
CREATE TABLE products (
    id INT PRIMARY KEY,
    price DECIMAL(10,2) CHECK (price > 0)
);
INSERT INTO products (id, price) VALUES (201, 150.00);
INSERT INTO products (id, price) VALUES (202, 200.00);
-- Violates CHECK constraint (price must be greater than 0)
-- INSERT INTO products (id, price) VALUES (203, -50.00); -- This will fail

-- 6. DEFAULT
CREATE TABLE customers (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    country VARCHAR(50) DEFAULT 'India'
);
INSERT INTO customers (id, name) VALUES (301, 'David Green');
INSERT INTO customers (id, name, country) VALUES (302, 'Emma Blue', 'USA');
-- DEFAULT constraint demonstration
SELECT * FROM customers; -- 'David Green' will have 'India' as the default country

-- 7. AUTO_INCREMENT
CREATE TABLE employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL
);
INSERT INTO employees (name) VALUES ('Michael Johnson');
INSERT INTO employees (name) VALUES ('Sarah Lee');
-- AUTO_INCREMENT demonstration
SELECT * FROM employees; -- IDs will be automatically generated

-- 8. INDEX
CREATE TABLE books (
    id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    author VARCHAR(100),
    INDEX (author)
);
INSERT INTO books (id, title, author) VALUES (401, 'MySQL Basics', 'John Writer');
INSERT INTO books (id, title, author) VALUES (402, 'Advanced SQL', 'Jane Coder');
-- Using INDEX for faster searches
EXPLAIN SELECT * FROM books WHERE author = 'John Writer';

-- 9. COMPOSITE PRIMARY KEY
CREATE TABLE order_items (
    order_id INT,
    product_id INT,
    quantity INT,
    PRIMARY KEY (order_id, product_id)
);
INSERT INTO order_items (order_id, product_id, quantity) VALUES (1001, 201, 2);
INSERT INTO order_items (order_id, product_id, quantity) VALUES (1002, 202, 1);
-- Violates COMPOSITE PRIMARY KEY constraint (duplicate order_id and product_id pair)
-- INSERT INTO order_items (order_id, product_id, quantity) VALUES (1001, 201, 5); -- This will fail

-- 10. FOREIGN KEY with ON DELETE CASCADE
CREATE TABLE payments (
    payment_id INT PRIMARY KEY,
    order_id INT,
    amount DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);
INSERT INTO payments (payment_id, order_id, amount) VALUES (501, 1001, 250.00);
INSERT INTO payments (payment_id, order_id, amount) VALUES (502, 1002, 150.00);
-- DELETE FROM orders WHERE order_id = 1001; -- This will also delete payment with payment_id = 501

-- 11. FOREIGN KEY with ON UPDATE CASCADE
CREATE TABLE enrollments (
    student_id INT,
    course_id INT,
    PRIMARY KEY (student_id, course_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id) ON UPDATE CASCADE
);
INSERT INTO enrollments (student_id, course_id) VALUES (101, 901);
INSERT INTO enrollments (student_id, course_id) VALUES (102, 902);
-- UPDATE students SET student_id = 103 WHERE student_id = 101; -- This will update enrollments too
