use employee;

-- Find employees earning more than average salary --
SELECT * FROM Employee WHERE salary > (SELECT AVG(salary)FROM Employee);

-- Find the second highest salary from Employees table --
SELECT MAX(salary) AS Second_Highest_Salary FROM Employee
WHERE salary < (SELECT MAX(salary) FROM Employee);

-- Find students whose age is greater than average age --
CREATE TABLE Students (
    std_id INT PRIMARY KEY,
    std_name VARCHAR(50),
    age INT
);
INSERT INTO Students VALUES(101, 'Arun', 21),(102, 'Priya', 22),(103, 'Ravi', 20),(104, 'Divya', 23),
(105, 'Kumar', 24);

SELECT * FROM Students WHERE age > (SELECT AVG(age)FROM Students);
select * from employee;

-- Find customers who placed orders above average order amount --
CREATE TABLE Customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id)
    REFERENCES Customers(customer_id)
);
INSERT INTO Customers VALUES(1, 'Arun'),(2, 'Priya'),(3, 'Ravi'),(4, 'Divya');
INSERT INTO Orders VALUES(201, 1, 2000),(202, 2, 5000),(203, 3, 3000),(204, 4, 8000);
SELECT AVG(order_amount) AS Average_Order_Amount FROM Orders;

-- Find employees working in the same department as Ravi --
alter table employee add department varchar(50);
UPDATE employee SET department = 'IT' WHERE emp_id = 101;
update employee set department = 'Testing' where emp_id =102;
update employee set department = 'IT' where emp_id =103;
update employee set department = 'HR' where emp_id =104;
SELECT * FROM Employee WHERE department =(SELECT department FROM Employee WHERE emp_name ='Ravi');

-- Find departments having the highest average salary --
SELECT department, AVG(salary) AS Average_Salary FROM Employee
GROUP BY department HAVING AVG(salary) =(SELECT MAX(dept_avg) 
FROM (SELECT AVG(salary) AS dept_avg FROM Employee GROUP BY department) AS Department_Averages);
