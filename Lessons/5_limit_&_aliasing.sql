SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 3;

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2 OFFSET 4;

SELECT *
FROM employee_demographics
ORDER BY age DESC
LIMIT 2, 4;
-- ALIASING

SELECT gender, AVG(age) AS avg_age
FROM employee_demographics
GROUP BY gender
HAVING avg_age > 40;

SELECT AVG(salary) AS average_salary
FROM employee_salary;
