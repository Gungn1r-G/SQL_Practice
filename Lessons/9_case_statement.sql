SELECT first_name,
last_name,
age,
CASE
	WHEN age<=30 THEN 'Young'
    WHEN age BETWEEN 31 AND 50 THEN 'Old'
    WHEN age >= 50 THEN 'Super OLD'
END AS age_bracket
FROM employee_demographics;

-- Pay increase and Bonus
-- < 50000 = 5%
-- > 50000 = 7%
-- Finance = 10% bonus

SELECT first_name,
last_name,
salary,
CASE
	WHEN salary < 50000 THEN salary + (salary * 0.05)
    WHEN salary > 50000 THEN salary + (salary * 0.07)
    WHEN salary = 50000 THEN salary + (salary * 0.05)
END AS New_salary,
CASE
 WHEN dept_id = 6 THEN (salary * 0.10)
 ELSE 'No_bonus'
END AS Bonus
FROM employee_salary;

SELECT *
FROM employee_salary;
SELECT *
FROM parks_departments;

-- Practice case_statements

SELECT first_name,
last_name,
age,
CASE
	WHEN age >= 40 THEN 'Senior'
    ELSE 'Under 40'
END AS Age_category
FROM employee_demographics;

SELECT first_name,
last_name,
age,
CASE
	WHEN age < 30 THEN 'Young'
    WHEN age BETWEEN 30 AND 40 THEN 'Middle Age'
    ELSE 'Senior' 
END AS Age_category
FROM employee_demographics;

SELECT first_name,
last_name,
salary,
CASE
	WHEN salary< 50000 THEN salary+salary *0.05
    WHEN salary BETWEEN 50000 AND 70000 THEN salary+salary*0.07
    WHEN salary>70000 THEN salary+salary*0.10
END AS New_salary
FROM employee_salary;

SELECT sal.first_name,
sal.last_name,
dep.department_name,
sal.salary,
CASE
	WHEN sal.salary < 50000 THEN 'Low'
    WHEN sal.salary BETWEEN 50000 AND 65000 THEN 'Medium'
    WHEN sal.salary > 65000 THEN 'High'
END AS Salary_level
FROM employee_salary AS sal
JOIN parks_departments AS dep
	ON sal.dept_id = dep.department_id
ORDER BY sal.salary DESC
;


SELECT sal.first_name,
sal.last_name,
dep.department_name,
salary,
CASE
	WHEN dep.department_name = 'Finance' THEN salary * 0.10
	WHEN sal.salary< 50000 THEN salary * 0.05
    WHEN sal.salary>= 50000 THEN salary * 0.07
    
END AS Bonus
FROM employee_salary AS sal
JOIN parks_departments AS dep
	ON sal.dept_id = dep.department_id
ORDER BY sal.salary DESC
;