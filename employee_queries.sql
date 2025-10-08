-- Top 3 highest salaries per department

SELECT department,name,salary
 FROM(
 SELECT * ,
 ROW_NUMBER()OVER(PARTITION BY department ORDER BY salary DESC) AS rn
 FROM Employees
 )AS ranked
 WHERE rn<=3;

-- Average salary per department
 
 SELECT department , AVG(salary) AS AVG_salary
 FROM Employees
 GROUP BY department;

-- highest salary employee overall:
 
 SELECT department,name,salary
 FROM Employees
 ORDER BY salary DESC
 LIMIT 1;
 
-- Count employees per department:
 SELECT department, COUNT(*) AS total_employees
FROM Employees
GROUP BY department;