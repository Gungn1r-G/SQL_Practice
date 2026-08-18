CREATE TEMPORARY TABLE temp_table
(
	first_name varchar(50),
    last_name varchar(50),
    favourite_movie varchar(100)
);

INSERT INTO temp_table
VALUES
(
'Gitesh','Kumar','Spider-Man'
);

SELECT *
FROM temp_table;


SELECT *
FROM employee_salary;

CREATE TEMPORARY TABLE salary_over_50k
SELECT *
FROM employee_salary
WHERE salary >= 50000;

SELECT *
FROM salary_over_50k;

-- PRACTICE

CREATE TEMPORARY TABLE High_Salary_Employees
SELECT first_name,last_name,occupation,salary
FROM employee_salary
WHERE salary > 50000
ORDER BY salary DESC;

SELECT *
FROM High_Salary_Employees;

CREATE TEMPORARY TABLE Department_Stats
SELECT dept_id,COUNT(*) AS Employee_Count,AVG(salary) AS Average_Salary
FROM employee_salary
GROUP BY dept_id;

SELECT *
FROM Department_Stats
WHERE Employee_Count >= 2 AND Average_Salary > 50000;


