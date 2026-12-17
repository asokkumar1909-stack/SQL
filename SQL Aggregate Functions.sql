USE hospital;

-- Create a patient table --
CREATE TABLE patients (
    patient_id INT PRIMARY KEY,
    patient_name VARCHAR(50) NOT NULL,
    age INT,
    email VARCHAR(100) UNIQUE,
    doctor_id INT,
    fees DECIMAL(10,2) DEFAULT 500
);

INSERT INTO patients(patient_id, patient_name, age, email, doctor_id, fees)
VALUES(101, 'Arun', 25, 'arun@gmail.com', 1, 1000),(102, 'Priya', 30, 'priya@gmail.com', 2, 1500),
(103, 'Ravi', 40, 'ravi@gmail.com', 1, 2000),(104, 'Divya', 35, 'divya@gmail.com', 3, 1200),
(105, 'Kumar', 28, 'kumar@gmail.com', 2, 1800),(106, 'Rahul', 22, 'rahul@gmail.com', 1, 800),
(107, 'Sneha', 29, 'sneha@gmail.com', 2, 1200),(108, 'Vijay', 45, 'vijay@gmail.com', 3, 2500),
(109, 'Meena', 32, 'meena@gmail.com', 4, 1800),(110, 'Karthik', 27, 'karthik@gmail.com', 5, 900),
(111, 'Anitha', 38, 'anitha@gmail.com', 1, 1500),(112, 'Suresh', 50, 'suresh@gmail.com', 2, 3000),
(113, 'Lakshmi', 24, 'lakshmi@gmail.com', 3, 1100),(114, 'Manoj', 35, 'manoj@gmail.com', 4, 2200),
(115, 'Deepa', 41, 'deepa@gmail.com', 5, 1600),(116, 'Ajay', 31, 'ajay@gmail.com', 1, 1300),
(117, 'Kavya', 26, 'kavya@gmail.com', 2, 950),(118, 'Prakash', 55, 'prakash@gmail.com', 3, 3500),
(119, 'Swathi', 33, 'swathi@gmail.com', 4, 1400),(120, 'Gokul', 28, 'gokul@gmail.com', 5, 1700),
(121, 'Naveen', 36, 'naveen@gmail.com', 1, 2000),(122, 'Pooja', 23, 'pooja@gmail.com', 2, 750),
(123, 'Mohan', 48, 'mohan@gmail.com', 3, 2800),(124, 'Geetha', 39, 'geetha@gmail.com', 4, 1900),
(125, 'Santhosh', 30, 'santhosh@gmail.com', 5, 1250),(126, 'Harini', 21, 'harini@gmail.com', 1, 600),
(127, 'Dinesh', 43, 'dinesh@gmail.com', 2, 2400),(128, 'Revathi', 34, 'revathi@gmail.com', 3, 1550),
(129, 'Bala', 52, 'bala@gmail.com', 4, 3200),(130, 'Nithya', 25, 'nithya@gmail.com', 5, 1050);


-- checking Minimum fees --
SELECT MIN(fees) FROM patients;

-- checking Miximum fees --
SELECT MAX(fees) FROM patients;

-- checking SUM of fees --
SELECT SUM(fees) FROM patients;

-- checking total count --
SELECT COUNT(*) FROM patients;

-- checking group by --
SELECT doctor_id, COUNT(*) AS total_patients FROM patients GROUP BY doctor_id;

SELECT doctor_id, SUM(fees) AS total_fees FROM patients GROUP BY doctor_id ORDER BY total_fees DESC;

-- checking avg --
SELECT AVG(fees) FROM patients;

SELECT * FROM patients ORDER BY fees DESC;
SELECT * FROM patients ORDER BY fees asc;

select * from patients;