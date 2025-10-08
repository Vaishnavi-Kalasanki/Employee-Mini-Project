# Employee Mini Project

## 📌 Objective
The goal of this mini project is to analyze employee salaries across different departments.  
We focus on:
- Finding the top 3 highest salaries per department
- Calculating the average salary per department
- Identifying the highest paid employee overall
- Counting employees per department

## 🛠 Tools Used
- **MySQL**: For storing and querying employee data
- **GitHub**: To showcase the project
- **Excel** : For visualization

## 💾 Dataset
- File: `dataset/Employees.csv`
- Columns:
  - Emp_id: Unique employee ID
  - Name: Employee name
  - Department: Department name
  - Salary: Employee salary

## 🧮 SQL Queries
1. **Top 3 highest salaries per department**


SELECT department, name, salary
FROM (
    SELECT *,
           ROW_NUMBER() OVER(PARTITION BY department ORDER BY salary DESC) AS rn
    FROM Employees
) AS ranked
WHERE rn <= 3;

2. Average salary per department

SELECT department, AVG(salary) AS AVG_salary
FROM Employees
GROUP BY department;

3. Highest paid employee overall

SELECT department, name, salary
FROM Employees
ORDER BY salary DESC
LIMIT 1;

4. Count of employees per department

SELECT department, COUNT(*) AS total_employees
FROM Employees
GROUP BY department;
