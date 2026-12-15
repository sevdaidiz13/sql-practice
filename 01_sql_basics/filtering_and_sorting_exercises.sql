
-- Lesson 03: Advanced Filtering and Sorting
-- Database: PostgreSQL
-- Table: employees

-- Exercise 1: Filter employees by salary range
SELECT *
FROM employees
WHERE salary BETWEEN 55000 AND 75000;


-- Exercise 2: Filter employees by multiple departments
SELECT name, salary
FROM employees
WHERE department IN ('IT', 'HR');


-- Exercise 3: Find names containing the letter 'r'
SELECT name
FROM employees
WHERE name LIKE '%r%';


-- Exercise 4: Find names with exactly five characters
SELECT name
FROM employees
WHERE name LIKE '_____';


-- Exercise 5: Find employees with a valid hire date
SELECT name
FROM employees
WHERE hire_date IS NOT NULL;


-- Exercise 6: List unique departments alphabetically
SELECT DISTINCT department
FROM employees
ORDER BY department ASC;


-- Exercise 7: Sort employees by salary in descending order
SELECT name, department, salary
FROM employees
ORDER BY salary DESC;


-- Exercise 8: Find the three lowest-paid employees
SELECT name, salary
FROM employees
ORDER BY salary ASC
LIMIT 3;


-- Exercise 9: Find the third highest-paid employee
SELECT name, salary
FROM employees
ORDER BY salary DESC
LIMIT 1 OFFSET 2;


-- Exercise 10: Filter and sort Finance employees
SELECT *
FROM employees
WHERE department = 'Finance'
    AND salary > 60000
ORDER BY salary DESC;


-- Exercise 11: Find the two highest-paid employees
-- hired in 2022 or later
SELECT *
FROM employees
WHERE hire_date >= '2022-01-01'
ORDER BY salary DESC
LIMIT 2;


-- Exercise 12: Combine department and salary filters
SELECT name, department, salary
FROM employees
WHERE department IN ('IT', 'Finance')
    AND salary BETWEEN 55000 AND 80000
ORDER BY salary DESC;


-- Additional Practice 1:
-- Find the two lowest-paid employees hired in 2023 or later
SELECT name, salary
FROM employees
WHERE hire_date >= '2023-01-01'
ORDER BY salary ASC
LIMIT 2;


-- Additional Practice 2:
-- Combine department filters, salary range and sorting
SELECT name, department, salary
FROM employees
WHERE department IN ('HR', 'Finance')
    AND salary BETWEEN 45000 AND 65000
ORDER BY salary ASC;


-- Additional Practice 3:
-- Find the second highest-paid employee hired before 2022
SELECT name, salary, hire_date
FROM employees
WHERE hire_date < '2022-01-01'
ORDER BY salary DESC
LIMIT 1 OFFSET 1;
