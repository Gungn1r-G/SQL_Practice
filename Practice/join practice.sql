SELECT *
FROM employee_demographics;

SELECT *
FROM employee_salary;

SELECT *
FROM parks_departments;

SELECT sal.first_name, 
sal.last_name,
dem.age,
sal.occupation,
sal.salary

FROM employee_demographics AS dem
RIGHT  JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
    WHERE sal.salary > 50000 AND dem.age >30
    ORDER BY sal.salary DESC
;


SELECT dep.department_name,
COUNT(*) AS Employee_count,
SUM(sal.salary) AS Total_salary

FROM employee_salary AS sal
JOIN parks_departments AS dep 
	ON sal.dept_id = dep.department_id
    GROUP BY dep.department_name
    HAVING Total_salary > 100000 AND Employee_count >= 2
    ORDER BY Total_salary DESC
;

SELECT dep.department_name,
COUNT(*) AS Employee_count,
AVG(sal.salary) AS Average_salary

FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
JOIN parks_departments AS dep
	ON sal.dept_id = dep.department_id
	WHERE dem.age >30
    GROUP BY dep.department_name
    HAVING Average_salary >55000
	ORDER BY Average_salary DESC
;

-- DISTINCT 
SELECT dept_id, COUNT(*)
FROM employee_salary
GROUP BY dept_id;

SELECT DISTINCT dept_id
FROM employee_salary;

SELECT DISTINCT gender
FROM employee_demographics;


SELECT distinct age
FROM employee_demographics;

SELECT DISTINCT occupation
FROM employee_salary;

SELECT occupation,count(*)
FROM employee_salary
GROUP BY occupation;



