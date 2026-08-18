SELECT first_name,last_name
FROM employee_demographics
UNION ALL
SELECT first_name,last_name
FROM employee_salary;


SELECT first_name,last_name,'OLD MAN' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Male'
UNION
SELECT first_name,last_name,'OLD LADY' AS Label
FROM employee_demographics
WHERE age > 40 AND gender = 'Female'
UNION
SELECT first_name,last_name,'HIGHLY PAID EMPOLOYEE' AS Label
FROM employee_salary
WHERE salary>70000
ORDER BY first_name,last_name
;

-- PRACTICE

SELECT first_name
FROM employee_demographics
UNION 
SELECT first_name
FROM employee_salary;


SELECT first_name,last_name
FROM employee_demographics
WHERE age > 40
UNION 
SELECT first_name,last_name
FROM employee_salary
WHERE salary >70000
;

SELECT first_name,last_name, 'OVER 40' AS CATEGORY
FROM employee_demographics
WHERE age > 40
UNION 
SELECT first_name,last_name, 'HIGH EARNER' AS CATEGORY
FROM employee_salary
WHERE salary >70000
ORDER BY first_name,last_name
;

SELECT first_name,last_name,age AS Value, 'YOUNG EMPLOYEE'AS Category
FROM employee_demographics
WHERE age < 30
UNION 
SELECT first_name,last_name,salary AS Value,'HIGH EARNER' AS Category
FROM employee_salary
WHERE salary >= 60000
ORDER BY first_name ASC
;

SELECT first_name,last_name,age AS Detail,'AGE 35+' AS Category
FROM employee_demographics
WHERE age >= 35
UNION ALL
SELECT first_name,last_name,salary AS Detail,'Salary 65k+' AS Category
FROM employee_salary
WHERE salary > 65000
ORDER BY first_name
;





