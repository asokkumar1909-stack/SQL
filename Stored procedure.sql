use practice;

-- Create a procedure that accepts DepartmentID and returns total employees, average salary, and highest salary--

DELIMITER //
CREATE PROCEDURE GetDepartmentDetails(
    IN p_department_id INT
)
BEGIN
    SELECT COUNT(*) AS Total_Employees, AVG(salary) AS Average_Salary, MAX(salary) AS Highest_Salary
    FROM employee WHERE department_id = p_department_id;
END //
DELIMITER ;

-- Create a procedure that performs employee insertion and display,delete --

DELIMITER //

CREATE PROCEDURE InsertEmployees(
    IN p_emp_id INT,
    IN p_emp_name VARCHAR(50),
    IN p_department_id INT,
    IN p_salary DECIMAL(10,2)
)
BEGIN
    DECLARE v_count INT DEFAULT 0;

    -- Error handling
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Validate employee ID
    IF p_emp_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee ID cannot be NULL';
    END IF;

    -- Validate employee name
    IF p_emp_name IS NULL OR TRIM(p_emp_name) = '' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee name cannot be empty';
    END IF;

    -- Validate department ID
    IF p_department_id IS NULL THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Department ID cannot be NULL';
    END IF;

    -- Validate salary
    IF p_salary IS NULL OR p_salary <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Salary must be greater than zero';
    END IF;

    -- Check duplicate employee ID
    SELECT COUNT(*)
    INTO v_count
    FROM employee
    WHERE emp_id = p_emp_id;

    IF v_count > 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Employee ID already exists';
    END IF;

    -- Insert employees
    INSERT INTO employees (emp_id,emp_name,department_id,salary)
    VALUES (p_emp_id,p_emp_name,p_department_id,p_salary);
    COMMIT;
END //
DELIMITER ;

DELIMITER //

CREATE PROCEDURE DisplayEmployees()
BEGIN
    SELECT * FROM employees;
END //
DELIMITER ;

DELIMITER //

-- Delete employee procedure --
CREATE PROCEDURE DeleteEmployees(IN p_emp_id INT)
BEGIN
    DELETE FROM employees
    WHERE emp_id = p_emp_id;
END //
DELIMITER ;

SELECT * FROM employees;