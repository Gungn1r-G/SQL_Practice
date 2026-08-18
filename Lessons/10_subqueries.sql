SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;


SELECT *
FROM employee_demographics
WHERE employee_id IN 
		(SELECT employee_id
			FROM employee_salary
			WHERE dept_id = 1)
;

SELECT first_name,last_name,salary,
	(SELECT AVG(salary) 
	FROM employee_salary) AS Average_salary
FROM employee_salary;

SELECT gender,AVG(age),MAX(age),MIN(age),COUNT(age)
FROM employee_demographics
GROUP BY gender;


SELECT AVG(max_age)
FROM (SELECT gender,
AVG(age) AS avg_age,
MAX(age) AS max_age,
MIN(age) AS min_age,
COUNT(age) AS count_age
FROM employee_demographics
GROUP BY gender) AS Aggregated_table
;

-- Practice

SELECT first_name,
       last_name,
       salary
FROM employee_salary
WHERE salary = (
    SELECT MAX(salary)
    FROM employee_salary
);

SELECT  first_name,last_name,salary
FROM employee_salary
WHERE salary = (SELECT MIN(salary)
				FROM employee_salary
);

SELECT first_name,
       last_name,
       salary
FROM employee_salary
WHERE dept_id IN (
    SELECT department_id
    FROM parks_departments
    WHERE department_name LIKE '%Parks%'
);

SELECT first_name, last_name,salary
FROM employee_salary
WHERE salary > ( SELECT MIN(salary)
				FROM employee_salary);

SELECT first_name,last_name,salary
FROM employee_salary
WHERE dept_id IN (SELECT department_id
				FROM parks_departments
                WHERE department_name LIKE '%Finance%' OR   department_name LIKE '%Healthcare%'
                # WHERE department_name IN ('Finance', 'Healthcare') can also write like this for simplification
				)
;

SELECT * 
FROM parks_departments;
SELECT *
FROM employee_salary;


SELECT first_name,last_name,occupation,salary
FROM employee_salary
WHERE dept_id IN
(SELECT department_id
FROM parks_departments
WHERE department_name LIKE '%Control%' OR department_name LIKE '%Works%')
ORDER BY salary DESC
;

SELECT first_name,last_name,salary
FROM employee_salary
WHERE salary> (SELECT AVG(salary)FROM employee_salary ) AND salary<(SELECT MAX(salary) FROM employee_salary)
ORDER BY salary DESC
;

SELECT first_name,last_name,salary, (SELECT AVG(salary) FROM employee_salary) AS Company_Average
FROM employee_salary;

SELECT first_name,last_name,occupation,salary
FROM employee_salary
WHERE dept_id IN (SELECT department_id
				FROM parks_departments 
				WHERE (department_name LIKE '%Finance%' OR  department_name LIKE '%Parks%') 
                )
AND
salary > (SELECT AVG(salary)
FROM employee_salary)
ORDER BY salary DESC
;