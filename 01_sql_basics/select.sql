-- Lesson 01: SQL Basics
-- SELECT Statement

-- Select all columns
SELECT *
FROM employees;

-- Select specific columns
SELECT name, salary
FROM employees;

-- Select unique departments
SELECT DISTINCT department
FROM employees;

-- Rename a column using an alias
SELECT name AS employee_name
FROM employees;
