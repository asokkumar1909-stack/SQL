-- ALTER (Constraints) and Aggregate Functions --

use practice;

create table students(
std_id int primary key,
std_email varchar(50),
phone_number bigint,
std_name varchar(100) not null,
age int
);

insert into students(std_id, std_email, phone_number, std_name, age)VALUES(101, 'arun@gmail.com', '9876543210', 'Arun', 21),
(102, 'priya@gmail.com', '9876543211', 'Priya', 22),(103, 'ravi@gmail.com', '9876543212', 'Ravi', 20),
(104, 'divya@gmail.com', '9876543213', 'Divya', 23),(105, 'kumar@gmail.com', '9876543214', 'Kumar', 24);

select * from students;

-- 1. Write a query to add a UNIQUE constraint to the email column and 
 -- drop the existing NOT NULL constraint from a column. --
alter table students add constraint unique_std_email unique (std_email);
alter table students modify std_name varchar(100) null;

-- 2. add a CHECK constraint to ensure that student age is greater than 18 --
alter table students add constraint check_age check(age>18);

-- 3. modify a column using ALTER TABLE and add a DEFAULT constraint with the value 'Chennai' --
alter table students add city varchar(50) default 'Chennai';

use practice;
create table employees (
    emp_id int primary key,
    emp_name varchar(100),
    department varchar(50),
    salary decimal(10,2)
);

insert into employees values (101, 'Arun', 'Testing', 30000), (102, 'Priya', 'IT', 45000),
(103, 'Ravi', 'Testing', 35000),(104, 'Divya', 'HR', 40000),(105, 'Kumar', 'IT', 50000);

-- find the SUM, AVG and COUNT of employee salaries from an employee table --
select sum(salary) from employees;
select avg(salary) from employees;
select count(salary) from employees;

-- find the MAX and MIN salary from an employee table and 
-- display the total number of employees in each department --
select max(salary) from employees;
select min(salary) from employees;
select department, count(*) as total_employees from employees group by department;
