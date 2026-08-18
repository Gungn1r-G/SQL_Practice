WITH CTE_Example(GENDER,AVG_SAL,MAX_SAL,MIN_SAL,COUNT_SAL) AS 	#here everything in the cte() overwrites the columns inside the cte query
(
SELECT gender, AVG(salary) AS avg_sal,MAX(salary) AS max_sal,MIN(salary) AS min_sal,COUNT(salary) AS count_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY  gender
)
SELECT * #when you build a CTE you need to use it right below it you can't use it after
FROM CTE_Example
;	

SELECT Avg(avg_sal) 
FROM CTE_Example;


#making multiple ctes for use
WITH CTE_Example AS
(
SELECT employee_id,gender,birth_date
FROM employee_demographics 
WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS
(
SELECT employee_id,salary
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM CTE_Example
JOIN CTE_Example2
	ON CTE_Example.employee_id = CTE_Example2.employee_id
;

-- Practice

WITH High_Earners AS
(
SELECT first_name,last_name,salary
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM High_Earners
ORDER BY salary DESC;

WITH Department_Salary AS 
(
SELECT dept_id,AVG(salary) AS Average_salary
FROM employee_salary
GROUP BY dept_id
)
SELECT *
FROM Department_Salary
WHERE Average_salary > 55000
;

WITH Employee_info AS
(
SELECT dem.employee_id,sal.first_name,sal.last_name,age,salary
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
    WHERE age >30

)
SELECT *
FROM Employee_info
WHERE salary > 50000
ORDER BY salary DESC
;

WITH Department_Stats AS
(
SELECT dept_id,COUNT(*) AS Employee_Count, AVG(salary) AS Average_Salary,SUM(salary) AS Total_Salary
FROM employee_salary
GROUP BY dept_id
)

SELECT *
FROM Department_Stats
WHERE Average_Salary > 50000 AND Employee_Count>=2
ORDER BY Average_Salary DESC
;

WITH Salary_Stats AS
(
SELECT AVG(salary) AS Average_salary
FROM employee_salary
),
High_Earners AS
(
SELECT first_name,last_name,salary
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM High_Earners
WHERE salary >(
SELECT *
FROM Salary_Stats
)
;