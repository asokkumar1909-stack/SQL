-- Assignment 2: Employee Database – DDL and DML --
 -- Create the database --
create database Employee;
use Employee;

-- Create the employee table --
create table employee (
    emp_id int primary key,
    emp_name varchar(50) not null,
    salary decimal(10,2),
    joining_date date,
    city varchar(50)
);

-- Insert 5 employee records --
insert into employee(emp_id, emp_name, salary, joining_date, city) 
values(101, 'Arun', 35000, '2023-01-15', 'Chennai'),(102, 'Priya', 40000, '2022-06-10', 'Bangalore'),
(103, 'Ravi', 45000, '2021-03-20', 'Hyderabad'),(104, 'Divya', 50000, '2020-11-05', 'Chennai'),
(105, 'Kumar', 30000, '2024-02-12', 'Coimbatore');

select * from employee;

-- Update the salary of one employee --
update employee set salary = 42000 where emp_id = 101;

-- Delete an employee record --
delete from employee where emp_id =105;

-- Add a new column experience --
alter table employee add experience int;
-- Modify the salary column datatype --
alter table employee modify salary decimal(12,2);
desc employee;

