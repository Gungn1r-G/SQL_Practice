SELECT CONCAT(first_name,' ',last_name) AS Full_Name,
dep.department_name,
sal.salary,
CASE
	WHEN sal.salary >= 70000 THEN 'High Earner'
	ELSE 'Standard Earner'
END AS Salary_Category
FROM employee_salary AS sal
JOIN parks_departments AS dep
	ON sal.dept_id = dep.department_id
   WHERE sal.salary >= 50000
ORDER BY sal.salary DESC
;

SELECT department_name, COUNT(*) AS Employee_Count
FROM employee_salary AS sal
JOIN parks_departments AS dep
	ON sal.dept_id = dep.department_id
    WHERE sal.salary > 50000
    GROUP BY dep.department_name
    HAVING Employee_Count >=2
    ORDER BY Employee_count DESC;
;
-- subquery
SELECT first_name,last_name,salary
FROM employee_salary
WHERE salary> (SELECT AVG(salary) FROM employee_salary) AND salary < (SELECT MAX(salary) FROM employee_salary)
ORDER BY salary DESC;
-- window function
SELECT first_name,last_name,dept_id,salary,RANK() OVER(PARTITION BY dept_id ORDER BY salary DESC) AS Salary_RANK
FROM employee_salary;


SELECT first_name,last_name,dept_id,salary,DENSE_RANK() OVER(PARTITION BY dept_id ORDER BY salary DESC) AS Salary_RANK
FROM employee_salary;
-- CTE
WITH Department_stats AS
(
SELECT dept_id,COUNT(*) AS Employee_Count,AVG(salary) AS Average_Salary
FROM employee_salary
GROUP BY dept_id
)
SELECT*
FROM Department_stats
WHERE Employee_Count >= 2 AND Average_Salary > 50000
ORDER BY Average_Salary DESC;