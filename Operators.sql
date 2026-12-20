use practice;

create table STAFF (
    STAFF_ID INT PRIMARY KEY,
    STAFF_NAME VARCHAR(50) NOT NULL,
    DEPARTMENT VARCHAR(50),
    CITY VARCHAR(50),
    AGE INT,
    SALARY DECIMAL(10,2),
    EXPERIENCE INT
);

INSERT INTO STAFF(STAFF_ID, STAFF_NAME, DEPARTMENT, CITY, AGE, SALARY, EXPERIENCE)
VALUES(101, 'Arun', 'Testing', 'Chennai', 25, 30000, 2),(102, 'Priya', 'IT', 'Bangalore', 28, 45000, 5),
(103, 'Ravi', 'Testing', 'Chennai', 30, 35000, 4),(104, 'Divya', 'HR', 'Coimbatore', 26, 40000, 3),
(105, 'Kumar', 'IT', 'Chennai', 32, 50000, 7),(106, 'Sneha', 'Finance', 'Madurai', 24, 28000, 1),
(107, 'Rahul', 'Testing', 'Bangalore', 29, 42000, 5),(108, 'Meena', 'HR', 'Chennai', 35, 55000, 10),
(109, 'Vijay', 'Finance', 'Coimbatore', 27, 32000, 3),(110, 'Anitha', 'IT', 'Madurai', 31, 48000, 6);

SELECT * FROM STAFF;

-- AND operator is used when both conditions must be TRUE --
SELECT * FROM STAFF WHERE DEPARTMENT = 'Testing' AND CITY = 'Chennai';

-- OR operator is used when at least one condition must be TRUE --
SELECT * FROM STAFF WHERE DEPARTMENT = 'Testing' OR DEPARTMENT = 'IT';

-- XOR operator It returns records when exactly one condition is TRUE, but not when both are TRUE --
SELECT * FROM STAFF WHERE DEPARTMENT = 'Testing' XOR CITY = 'Chennai';

-- IN operator checks whether a value matches any value in a given list--
SELECT * FROM STAFF WHERE DEPARTMENT IN ('Testing', 'IT', 'HR');
SELECT * FROM STAFF WHERE CITY IN ('Chennai', 'Madurai');

-- NOT operator reverses a condition. TRUE becomes FALSE, and FALSE becomes TRUE --
SELECT * FROM STAFF WHERE NOT DEPARTMENT = 'Testing';
SELECT * FROM STAFF WHERE DEPARTMENT != 'Testing';
SELECT * FROM STAFF WHERE age NOT IN (28);

-- BETWEEN operator checks whether a value falls within a range --
SELECT * FROM STAFF WHERE SALARY BETWEEN 30000 AND 45000;
SELECT * FROM STAFF WHERE AGE BETWEEN 25 AND 30;

set sql_safe_updates=0;
update staff set salary= salary+10000 where salary between 30000 and 40000;