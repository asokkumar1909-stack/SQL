-- 1. Student Database – DDL, DML and Constraints --

create database college;
use college;

-- Create the student table with constraints --
CREATE TABLE student (
    student_id int primary key,
    student_name varchar(50) not null,
    age int check (age >= 18),
    email varchar(100) unique,
    department varchar(50) not null,
    phone varchar(15) unique
);
-- Insert 5 student records (DML) --
insert into student(student_id, student_name, age, email, department, phone)
values(101, 'Arun', 21, 'arun@gmail.com', 'Testing', '9876543210'),
(102, 'Priya', 22, 'priya@gmail.com', 'IT', '9876543211'),(103, 'Ravi', 23, 'ravi@gmail.com', 'HR', '9876543212'),
(104, 'Divya', 20, 'divya@gmail.com', 'Java', '9876543213'),
(105, 'Kumar', 24, 'kumar@gmail.com', 'Development', '9876543214');

 select * from student;
 
 -- Update one student's department --
update student set department = 'Graphics' WHERE student_id = 101;

