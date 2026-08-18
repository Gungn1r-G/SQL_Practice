
SELECT *
FROM employee_salary
WHERE salary >= 50000;


CREATE PROCEDURE large_salaries()
SELECT *
FROM employee_salary
WHERE salary >= 50000;

CALL large_salaries();

DELIMITER $$
CREATE PROCEDURE large_salaries3()
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary >= 50000;
	SELECT *
	FROM employee_salary
	WHERE salary >= 10000;
END $$
DELIMITER ;

CALL large_salaries3();

CALL new_procedure();

DELIMITER $$
CREATE PROCEDURE large_salaries3()
BEGIN
	SELECT *
	FROM employee_salary
	WHERE salary >= 50000;
	SELECT *
	FROM employee_salary
	WHERE salary >= 10000;
END $$
DELIMITER ;






DELIMITER $$
CREATE PROCEDURE large_salaries4(muffin INT)  #employee_id_param or p_employee_id instead of muffin
BEGIN
	SELECT salary
	FROM employee_salary
    WHERE employee_id = muffin;
END $$
DELIMITER ;

CALL large_salaries4(1);

DROP PROCEDURE large_salaries;
DROP PROCEDURE large_salaries2;
DROP PROCEDURE large_salaries3;
DROP PROCEDURE large_salaries4;
DROP PROCEDURE new_procedure;

-- Practice
DROP PROCEDURE IF EXISTS High_Salary_Employees;
DELIMITER $$
CREATE PROCEDURE High_Salary_Employees()
BEGIN
SELECT first_name,last_name,occupation,salary
FROM employee_salary
WHERE salary > 50000
ORDER BY salary DESC;
END $$
DELIMITER ;

CALL High_Salary_Employees();

DROP PROCEDURE IF EXISTS employees_by_salary;
DELIMITER $$
CREATE PROCEDURE employees_by_salary(min_salary INT)
BEGIN
SELECT first_name,last_name,salary
FROM employee_salary
WHERE salary > min_salary
ORDER BY salary DESC;
END $$
DELIMITER ;

CALL employees_by_salary(60000);


DROP PROCEDURE IF EXISTS employees_by_salary_range;
DELIMITER $$
CREATE PROCEDURE employees_by_salary_range(min_salary INT, max_salary INT)
BEGIN
	SELECT first_name,last_name,occupation,salary
    FROM employee_salary
    WHERE salary >= min_salary AND salary <= max_salary
    ORDER BY salary DESC;
END $$
DELIMITER ;

CALL employees_by_salary_range(60000, 90000);
