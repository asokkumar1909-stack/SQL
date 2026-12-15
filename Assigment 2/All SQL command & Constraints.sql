-- Create the database --
create database hospital;
use hospital;

-- Create the patient table with constraints --
create table patient (
    patient_id int primary key,
    patient_name varchar(50) not null,
    age int check(age > 0),
    email varchar(100) unique,
    doctor_id int,
    fees decimal(10,2) default 500
);

-- Insert 5 patient records --
insert into patient(patient_id, patient_name, age, email, doctor_id, fees)
values(101, 'Arun', 25, 'arun@gmail.com', 1, 1000),(102, 'Priya', 30, 'priya@gmail.com', 2, 1500),
(103, 'Ravi', 40, 'ravi@gmail.com', 1, 2000),(104, 'Divya', 35, 'divya@gmail.com', 3, 1200),
(105, 'Kumar', 28, 'kumar@gmail.com', 2, 1800);

select * from patient;

-- checking primary key duplicate--
insert into patient values(101, 'Sam', 25, 'sam@gmail.com', 2, 1000);

-- checking NULL patient name --
insert into patient values(107, NULL, 25, 'test@gmail.com', 2, 1000);

-- checking unique email (usinf duplicate email)--
insert into patient values (108, 'John', 25, 'arun@gmail.com', 2, 1000);

-- checking the DEFAULT constraint for fess--
insert into patient(patient_id, patient_name, age, email, doctor_id)
values(106, 'Rahul', 32, 'rahul@gmail.com', 1);

-- Check constraint --
insert into patient values(102, 'Priya', -5, 'priya@gmail.com', 2, 1500);


desc patient;