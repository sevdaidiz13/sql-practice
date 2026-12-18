
-- Lesson 05: GROUP BY and HAVING
-- Database: PostgreSQL
-- Table: employees


-- Exercise 1: Count employees by department
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department;


-- Exercise 2: Calculate total salary by department
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department;


-- Exercise 3: Calculate average salary by department
SELECT department, ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department;


-- Exercise 4: Generate a department salary report
SELECT department,
       COUNT(*) AS employee_count,
       SUM(salary) AS total_salary,
       ROUND(AVG(salary), 2) AS average_salary,
       MIN(salary) AS min_salary,
       MAX(salary) AS max_salary
FROM employees
GROUP BY department;


-- Exercise 5: Find departments with at least three employees
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) >= 3;


-- Exercise 6: Find departments with average salary above 60000
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 60000;


-- Exercise 7: Filter individual salaries before grouping
SELECT department, AVG(salary) AS average_salary
FROM employees
WHERE salary > 60000
GROUP BY department;


-- Exercise 8: Find departments with total salary above 100000
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
HAVING SUM(salary) > 100000;


-- Exercise 9: Combine WHERE, GROUP BY and HAVING
SELECT department, COUNT(*) AS employee_count
FROM employees
WHERE hire_date >= '2022-01-01'
GROUP BY department
HAVING COUNT(*) >= 2;


-- Exercise 10: Rank departments by average salary
SELECT department, ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
ORDER BY average_salary DESC;


-- Exercise 11: Find the department with the highest average salary
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department
ORDER BY average_salary DESC, department
LIMIT 1;


-- Exercise 12: Group by department and hire year
SELECT department,
       EXTRACT(YEAR FROM hire_date) AS hire_year,
       COUNT(*) AS employee_count
FROM employees
GROUP BY department, EXTRACT(YEAR FROM hire_date)
ORDER BY department, hire_year;


-- Exercise 13: Filter departments by salary range
SELECT department, MAX(salary) - MIN(salary) AS salary_range
FROM employees
GROUP BY department
HAVING MAX(salary) - MIN(salary) > 10000;


-- Additional Practice 1: Use parentheses with AND and OR
SELECT department, COUNT(*) AS employee_count
FROM employees
WHERE (department = 'IT' OR department = 'Finance')
    AND salary > 70000
GROUP BY department;


-- Additional Practice 2: Use IN and BETWEEN together
SELECT department, SUM(salary) AS total_salary
FROM employees
WHERE department IN ('Finance', 'HR')
    AND salary BETWEEN 55000 AND 70000
GROUP BY department;


-- Additional Practice 3: Find the second-highest department salary total
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department
ORDER BY total_salary DESC, department
LIMIT 1 OFFSET 1;


-- Additional Practice 4: Find departments with exactly two employees
SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
HAVING COUNT(*) = 2;


-- Additional Practice 5: Calculate salary totals after filtering
SELECT department, SUM(salary) AS total_salary
FROM employees
WHERE salary >= 65000
GROUP BY department;
