
-- CREATE – Create the Student table--
CREATE TABLE Student (
    id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    department VARCHAR(50),
    city VARCHAR(50)
);
-- INSERT – Insert 5 student records --
INSERT INTO Student (id, name, age, department, city)
VALUES (101, 'Arun', 22, 'Testing', 'Chennai'),(102, 'Priya', 23, 'IT', 'Bangalore'),
(103, 'Ravi', 21, 'HR', 'Coimbatore'),(104, 'Divya', 24, 'Testing', 'Chennai'),
(105, 'Kumar', 22, 'Development', 'Madurai');

-- Update the department of the student whose ID is 101 to Java--
update Student set department = 'Java' where id = 101;

-- Delete the student record whose ID is 105 --
delete from student where id = 105;

-- Display all student records--
select * from student;
