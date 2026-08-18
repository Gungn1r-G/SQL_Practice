SELECT gender, AVG(age)
FROM employee_demographics
GROUP BY gender;

SELECT occupation,salary
FROM employee_salary
GROUP BY occupation,salary;

SELECT gender,AVG(age), MAX(age), MIN(age),COUNT(age)
FROM employee_demographics
GROUP BY gender;

#order by

SELECT *
FROM employee_demographics
ORDER BY first_name ASC;

SELECT occupation,COUNT(*)
FROM employee_salary
GROUP BY occupation
ORDER BY COUNT(*) DESC ;

SELECT occupation,AVG(salary)
FROM employee_salary
GROUP BY occupation
ORDER BY AVG(salary);

SELECT *
FROM employee_demographics
ORDER BY age, gender;

SELECT *
FROM employee_demographics
ORDER BY 5, 4; #not reccomended but can do to sort columns form column number


SELECT occupation , SUM(salary)
FROM employee_salary
GROUP BY occupation;

