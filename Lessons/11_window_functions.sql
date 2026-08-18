SELECT  dem.first_name,dem.last_name,gender,AVG(salary) AS Avg_salary
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY dem.first_name,dem.last_name,gender;
;
-- WINDOW Function
SELECT dem.first_name,dem.last_name,gender,AVG(salary) OVER(PARTITION BY gender)
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
;

SELECT dem.first_name,dem.last_name,gender,salary,sum(salary) OVER(PARTITION BY gender ORDER BY dem.employee_id) AS Rolling_total
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
;

SELECT dem.employee_id, dem.first_name, dem.last_name, gender, salary,
ROW_NUMBER() OVER (PARTITION BY gender ORDER BY salary DESC) AS row_num,
RANK() OVER (PARTITION BY gender ORDER BY salary DESC) AS rank_num,
DENSE_RANK() OVER (PARTITION BY gender ORDER BY salary DESC) AS dense_rank_num
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id;
    
-- Practice

SELECT first_name,last_name,gender, AVG(age)OVER(PARTITION BY gender) AS Average_age
FROM employee_demographics;

SELECT first_name,last_name,gender,age,SUM(age) OVER(PARTITION BY gender) AS Total_age
FROM employee_demographics;

SELECT first_name,last_name,gender,age,ROW_NUMBER() OVER(PARTITION BY gender ORDER by age DESC) AS ROW_No
FROM employee_demographics;

SELECT first_name,last_name,gender,age,RANK() OVER(PARTITION BY gender ORDER by age DESC) AS AGE_rank
FROM employee_demographics;

SELECT first_name,last_name,dept_id,salary, DENSE_RANK() OVER(PARTITION BY dept_id ORDER BY salary DESC) AS salary_rank
from employee_salary;
