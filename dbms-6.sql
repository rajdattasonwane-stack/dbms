create database emp_management;
use emp_management;
CREATE TABLE Employees (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50),
    salary DECIMAL(10,2)
);
CREATE TABLE Employee_Audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    emp_id INT,
    operation VARCHAR(10),
    old_salary DECIMAL(10,2),
    new_salary DECIMAL(10,2),
    action_date DATETIME DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO Employees VALUES
(1, 'Rahul Patil', 'IT', 50000),
(2, 'Neha Sharma', 'HR', 45000),
(3, 'Amit Verma', 'IT', 60000),
(4, 'Sneha Kulkarni', 'Finance', 55000);

SELECT * FROM Employees;

DELIMITER //

CREATE TRIGGER emp_insert_trigger
AFTER INSERT ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Audit(emp_id, operation, old_salary, new_salary)
    VALUES (NEW.emp_id, 'INSERT', NULL, NEW.salary);
END;
//
DELIMITER ;

DELIMITER //

CREATE TRIGGER emp_update_trigger
AFTER UPDATE ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Audit(emp_id, operation, old_salary, new_salary)
    VALUES (NEW.emp_id, 'UPDATE', OLD.salary, NEW.salary);
END;
//

DELIMITER ;

DELIMITER //

CREATE TRIGGER emp_delete_trigger
AFTER DELETE ON Employees
FOR EACH ROW
BEGIN
    INSERT INTO Employee_Audit(emp_id, operation, old_salary, new_salary)
    VALUES (OLD.emp_id, 'DELETE', OLD.salary, NULL);
END;
//

DELIMITER ;


INSERT INTO Employees VALUES (5, 'Viraj Patel', 'IT', 70000);
select * from Employee_Audit;

UPDATE Employees SET salary = 80000 WHERE emp_id = 1;
DELETE FROM Employees WHERE emp_id = 2;

DELIMITER //

CREATE PROCEDURE update_salary_cursor()
BEGIN
    DECLARE done INT DEFAULT 0;
    DECLARE v_emp_id INT;
    DECLARE v_salary DECIMAL(10,2);

    -- Cursor (same as your logic)
    DECLARE emp_cursor CURSOR FOR
        SELECT emp_id, salary 
        FROM Employees 
        WHERE department = 'IT';

    -- Handler (replacement of EXIT WHEN NOTFOUND)
    DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = 1;

    OPEN emp_cursor;

    read_loop: LOOP
        FETCH emp_cursor INTO v_emp_id, v_salary;

        IF done THEN
            LEAVE read_loop;
        END IF;

        -- Same logic as your code
        UPDATE Employees
        SET salary = v_salary * 1.10
        WHERE emp_id = v_emp_id;

    END LOOP;

    CLOSE emp_cursor;
END;
//

DELIMITER ;

CALL update_salary_cursor();

SELECT * FROM Employees;
SELECT * FROM Employee_Audit;

DELIMITER //

CREATE TRIGGER salary_checktrigger
BEFORE INSERT ON Employees
FOR EACH ROW
BEGIN
    IF NEW.salary <= 10000 THEN

      
        INSERT INTO Employee_Audit(emp_id, operation, old_salary, new_salary, action_date)
        VALUES (NEW.emp_id, 'INVALID_INSERT', NULL, NEW.salary, NOW());

      
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Invalid Salary: must be greater than 10000';

    END IF;
END;
//

DELIMITER ;

INSERT INTO Employees VALUES (6, 'Test User', 'IT', 9000);
