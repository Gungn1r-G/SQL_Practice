SELECT *
FROM employee_salary;

SELECT *
FROM employee_salary
WHERE first_name='Leslie';

SELECT *
FROM employee_salary
WHERE salary<=50000;

SELECT *
FROM employee_demographics
WHERE gender!= 'Male';

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01' 
AND gender ='Male';

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01' 
OR gender ='Male';

SELECT *
FROM employee_demographics
WHERE birth_date > '1985-01-01' 
OR NOT gender ='Male';
-- Pemdas
SELECT *
FROM employee_demographics
WHERE (first_name = 'Leslie' AND age =44) OR age>55;
 -- Like statemnet
SELECT *
FROM employee_demographics
WHERE first_name LIKE 'a___%'; #_ is for charachter and % for other charachters after or before]

SELECT *
FROM employee_demographics
WHERE birth_date LIKE '1989%';





