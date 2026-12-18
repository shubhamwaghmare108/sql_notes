-- Use the desired database
USE class11;

-- Drop tables if they already exist to avoid errors
DROP TABLE IF EXISTS Enrollment;
DROP TABLE IF EXISTS Orders;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Courses;

-- Create Courses table
CREATE TABLE Courses (
    CourseId INT PRIMARY KEY,
    CourseName VARCHAR(100) NOT NULL,
    Instructor VARCHAR(100) NOT NULL
);

-- Create Student table with various constraints
CREATE TABLE Student (
    Id INT AUTO_INCREMENT PRIMARY KEY, -- Ensuring unique student ID with auto-increment
    LastName VARCHAR(50) NOT NULL, -- Last name cannot be NULL
    FirstName VARCHAR(50) NOT NULL, -- First name cannot be NULL
    Age INT CHECK (Age >= 18), -- CHECK constraint to ensure age is at least 18
    Email VARCHAR(100) UNIQUE, -- Ensuring email is unique
    City VARCHAR(35) DEFAULT 'Unknown' -- Default city if not provided
);

-- Create Enrollment table to demonstrate Composite Key and CASCADE operations
CREATE TABLE Enrollment (
    StudentId INT,
    CourseId INT,
    EnrollmentDate DATE DEFAULT (CURRENT_DATE),
    PRIMARY KEY (StudentId, CourseId), -- Composite Primary Key
    FOREIGN KEY (StudentId) REFERENCES Student(Id) ON DELETE CASCADE ON UPDATE CASCADE, -- Cascade Delete & Update
    FOREIGN KEY (CourseId) REFERENCES Courses(CourseId) ON DELETE CASCADE ON UPDATE CASCADE -- Cascade Delete & Update
);

-- Create Orders table with a Foreign Key Constraint
CREATE TABLE Orders (
    OrderId INT AUTO_INCREMENT PRIMARY KEY,
    StudentId INT,
    OrderDate DATE DEFAULT (CURRENT_DATE),
    Amount DECIMAL(10,2) NOT NULL CHECK (Amount > 0), -- CHECK constraint to ensure positive amount
    FOREIGN KEY (StudentId) REFERENCES Student(Id) ON DELETE CASCADE ON UPDATE CASCADE -- Enforce referential integrity
);

-- Insert values into Courses table
INSERT INTO Courses (CourseId, CourseName, Instructor) VALUES
(101, 'Mathematics', 'Prof. Smith'),
(102, 'Science', 'Dr. Johnson'),
(103, 'History', 'Prof. Brown');

-- Insert values into Student table
INSERT INTO Student (Id, LastName, FirstName, Age, Email, City) VALUES
(1, 'Hanks', 'Peter', 25, 'peter@example.com', 'New York'),  
(2, 'Smith', 'Amanda', 22, 'amanda@example.com', 'Florida'),
(3, 'Lee', 'Amanda', 20, 'lee@example.com', 'Chicago');

-- Insert values into Enrollment table (Composite Key Example)
INSERT INTO Enrollment (StudentId, CourseId) VALUES
(1, 101),
(1, 102),
(2, 103),
(3, 101);

-- Insert values into Orders table
INSERT INTO Orders (StudentId, OrderDate, Amount) VALUES (1, '2024-03-06', 150.00);
INSERT INTO Orders (StudentId, OrderDate, Amount) VALUES (2, '2024-03-07', 200.00);

-- Update operations
UPDATE Student SET City = 'Boston' WHERE Id = 1;
UPDATE Enrollment SET EnrollmentDate = '2024-03-01' WHERE StudentId = 1 AND CourseId = 101;

-- Delete operations
DELETE FROM Student WHERE Id = 3; -- This will cascade delete related enrollments and orders
DELETE FROM Courses WHERE CourseId = 103; -- This will cascade delete related enrollments

-- Display table structures
DESCRIBE Student;
DESCRIBE Courses;
DESCRIBE Enrollment;
DESCRIBE Orders;

-- Check inserted data
SELECT * FROM Student;
SELECT * FROM Courses;
SELECT * FROM Enrollment;
SELECT * FROM Orders;
