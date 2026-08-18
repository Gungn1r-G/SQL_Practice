SELECT LENGTH('skyfall');

SELECT first_name, LENGTH(first_name)
FROM employee_demographics
ORDER BY 2; #here 2 means that sorting is done according to column 2

SELECT UPPER('sky'); #uppercase
SELECT LOWER('SKY'); #lowercase

SELECT first_name, UPPER(first_name)
FROM employee_demographics
;

SELECT TRIM('            sky         ');   #trim gets rid of the white spaces
SELECT LTRIM('            sky         ');   #lefttrim
SELECT RTRIM('            sky         ');   #righttrim

SELECT first_name, 
LEFT(first_name,4), #we specify how many charachters from left side we want to select
RIGHT(first_name,4), #we specify how many charachters from right side we want to select
SUBSTRING(first_name,3,2), #start at 3 and take 2 charachters
birth_date,
SUBSTRING(birth_date,6,2) AS birth_month
FROM employee_demographics;

SELECT first_name,REPLACE(first_name,'a','z') #replace a with z in first name column
FROM employee_demographics;

SELECT LOCATE('x','Alexander') #locates the letter
;

SELECT first_name,LOCATE('An',first_name)
FROM employee_demographics
;

SELECT first_name,last_name,
CONCAT(first_name,' ',last_name) AS full_name #concatenates 2 strings
FROM employee_demographics;

-- STRING Practice
SELECT first_name,UPPER(first_name)
FROM employee_demographics;

SELECT first_name,last_name,
CONCAT(first_name,' ',last_name) AS full_name
FROM employee_demographics;

SELECT first_name,LEFT(first_name,3) AS Short_name
FROM employee_demographics;

SELECT first_name, SUBSTRING(first_name,2,3) AS Name_part
FROM employee_demographics;

SELECT first_name,last_name, 
CONCAT(LEFT(first_name,1), LEFT(last_name,1)) AS Initials
FROM employee_demographics;

SELECT first_name, LENGTH(first_name) AS Name_length
FROM employee_demographics
ORDER BY Name_length DESC;

SELECT first_name,
occupation,
REPLACE(occupation,'Manager','Supervisor') AS Updated_Occupation
FROM employee_salary;

SELECT first_name,LOCATE('a',first_name)AS A_position
FROM  employee_demographics;


SELECT first_name,last_name,
CONCAT(LEFT(UPPER(first_name),2),LEFT(UPPER(last_name),3)) AS Employee_code
FROM employee_demographics;

SELECT CONCAT(sal.first_name,' ',sal.last_name) AS Full_name,
UPPER(dep.department_name) AS Department,
CONCAT(LEFT(UPPER(sal.first_name),2),LEFT(UPPER(sal.last_name),2)) AS Employee_code,
sal.salary
FROM employee_salary AS sal
JOIN parks_departments AS dep
	ON sal.dept_id = dep.department_id
    WHERE sal.salary > 50000
    ORDER BY sal.salary DESC
;




