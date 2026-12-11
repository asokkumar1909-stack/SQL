
CREATE DATABASE schoolDB;
USE schoolDB;

CREATE TABLE students (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    grade VARCHAR(10)
);
INSERT INTO students (id, name, age, grade) VALUES(1, 'Arun', 15, 'A'),
(2, 'Priya', 14, 'B'),(3, 'Ravi', 16, 'D'),(4, 'Divya', 15, 'C'),(5, 'Kumar', 14, 'B');

SELECT * FROM students;
DROP DATABASE schoolDB;



CREATE DATABASE companyDB;
USE companyDB;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) DEFAULT 30000
);
-- Add a UNIQUE constraint on email --
ALTER TABLE employees ADD email VARCHAR(100);
ALTER TABLE employees ADD CONSTRAINT unique_email UNIQUE (email);

INSERT INTO employees (id, name, salary, email) VALUES(101, 'Arun', 35000, 'arun@gmail.com'),
(102, 'Priya', 40000, 'priya@gmail.com'),(103, 'Ravi', 45000, 'ravi@gmail.com'),
(104, 'Divya', 50000, 'divya@gmail.com'),(105, 'Kumar', 30000, 'kumar@gmail.com');

SELECT * FROM employees;

-- Try inserting a duplicate email to see the error --
INSERT INTO employees (id, name, salary, email) VALUES (106, 'Rahul', 35000, 'arun@gmail.com');

-- Drop the table and recreate it with CHECK constraint for salary > 0 --
DROP TABLE employees;

CREATE TABLE employees (
    id INT PRIMARY KEY,
    name VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) DEFAULT 30000,
    email VARCHAR(100) UNIQUE,
    CHECK (salary > 0)
);
INSERT INTO employees VALUES (101, 'Arun', 35000, 'arun@gmail.com');
-- Now try an invalid salary --
INSERT INTO employees VALUES (102, 'Priya', -5000, 'priya@gmail.com');


