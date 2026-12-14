-- Lesson 02: WHERE Clause
-- Filtering and Logical Operators
-- Author: Sevda Idiz

-- Exercise 1: Employees earning less than 55000
SELECT *
FROM employees
WHERE salary < 55000;

-- Exercise 2: Names and salaries of Finance employees
SELECT name, salary
FROM employees
WHERE department = 'Finance';

-- Exercise 3: Employees earning at least 60000
SELECT *
FROM employees
WHERE salary >= 60000;

-- Exercise 4: HR employees earning more than 48000
SELECT *
FROM employees
WHERE department = 'HR'
    AND salary > 48000;

-- Exercise 5: IT employees or employees earning over 65000
SELECT *
FROM employees
WHERE department = 'IT'
    OR salary > 65000;

-- Exercise 6: Employees outside the Finance department
SELECT *
FROM employees
WHERE NOT department = 'Finance';
