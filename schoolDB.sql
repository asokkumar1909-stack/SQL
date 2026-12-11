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

SELECT curdate();
SELECT CURTIME();
SELECT NOW();
SELECT DATE_FORMAT(NOW(), '09-07-2000');