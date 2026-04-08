CREATE DATABASE employee_analysis;
USE employee_analysis;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    designation VARCHAR(50),
    salary DECIMAL(10,2),
    experience_years DECIMAL(4,1),
    location VARCHAR(50)
);
INSERT INTO employees (employee_id, full_name, age, gender, department, designation, salary, experience_years, location) VALUES
(1, 'Aarav Sharma', 24, 'Male', 'IT', 'Software Engineer', 65000.00, 2.5, 'Mumbai'),
(2, 'Ananya Patil', 29, 'Female', 'HR', 'HR Associate', 32000.00, 4.0, 'Pune'),
(3, 'Rohan Mehta', 35, 'Male', 'Finance', 'Finance Analyst', 72000.00, 8.0, 'Mumbai'),
(4, 'Sneha Iyer', 42, 'Female', 'Operations', 'Operations Manager', 98000.00, 14.0, 'Bengaluru'),
(5, 'Aditya Nair', 31, 'Male', 'IT', 'Senior Developer', 115000.00, 9.5, 'Hyderabad'),
(6, 'Priya Deshmukh', 27, 'Female', 'Sales', 'Sales Executive', 42000.00, 3.0, 'Mumbai'),
(7, 'Karan Verma', 38, 'Male', 'IT', 'Software Engineer', 78000.00, 11.0, 'Pune'),
(8, 'Neha Kulkarni', 45, 'Female', 'Finance', 'Finance Analyst', 68000.00, 16.0, 'Mumbai'),
(9, 'Arjun Singh', 26, 'Male', 'Sales', 'Sales Executive', 39000.00, 2.0, 'Delhi'),
(10, 'Meera Joshi', 33, 'Female', 'HR', 'HR Associate', 36000.00, 7.0, 'Mumbai'),
(11, 'Vikram Rao', 41, 'Male', 'Operations', 'Operations Manager', 105000.00, 13.0, 'Chennai'),
(12, 'Aisha Khan', 30, 'Female', 'IT', 'Software Engineer', 85000.00, 6.0, 'Mumbai'),
(13, 'Rahul Kapoor', 37, 'Male', 'Finance', 'Finance Analyst', 76000.00, 10.5, 'Hyderabad'),
(14, 'Simran Gill', 28, 'Female', 'Sales', 'Sales Executive', 47000.00, 5.0, 'Pune'),
(15, 'Amit Tiwari', 50, 'Male', 'IT', 'Senior Developer', 128000.00, 20.0, 'Mumbai');






SELECT * FROM employees;







select * FROM employees
Where department = 'IT';



SELECT full_name, department, designation, salary
FROM employees 
WHERE salary > 60000;



SELECT DISTINCT department
FROM employees;


SELECT * FROM employees
WHERE location = 'Mumbai';

SELECT full_name, designation, salary
FROM employees
ORDER BY salary DESC;


SELECT * FROM employees
WHERE full_name LIKE 'A%';

SELECT department, AVG(salary) AS avg_salary
FROM employees
GROUP BY department;


SELECT department, COUNT(*) AS employee_count
FROM employees
GROUP BY department
ORDER BY employee_count DESC
LIMIT 1;


SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department;


SELECT full_name, age,
       CASE
           WHEN age BETWEEN 22 AND 30 THEN 'Junior'
           WHEN age BETWEEN 31 AND 40 THEN 'Mid-Level'
           WHEN age BETWEEN 41 AND 55 THEN 'Senior'
           ELSE 'Outside Range'
       END AS employee_level
FROM employees;

SELECT MIN(salary) AS min_salary, MAX(salary)
AS max_salary
FROM employees
WHERE department = 'IT';



SELECT full_name, designation, salary,
       CASE
           WHEN designation = 'HR Associate' AND salary BETWEEN 25000 AND 40000 THEN 'Within Range'
           WHEN designation = 'Software Engineer' AND salary BETWEEN 50000 AND 90000 THEN 'Within Range'
           WHEN designation = 'Senior Developer' AND salary BETWEEN 90000 AND 140000 THEN 'Within Range'
           WHEN designation = 'Sales Executive' AND salary BETWEEN 30000 AND 55000 THEN 'Within Range'
           WHEN designation = 'Finance Analyst' AND salary BETWEEN 45000 AND 80000 THEN 'Within Range'
           WHEN designation = 'Operations Manager' AND salary BETWEEN 80000 AND 120000 THEN 'Within Range'
           ELSE 'Outside Range'
       END AS salary_range_status
FROM employees;



CREATE VIEW high_salary_employees AS
SELECT * FROM employees
WHERE salary > 80000;


SELECT full_name, department, salary, experience_years
FROM high_salary_employees
WHERE experience_years > 5;



SELECT *
FROM employees
WHERE salary BETWEEN 50000 AND 100000;


SELECT full_name, department, salary,
       RANK() OVER (ORDER BY salary DESC) AS salary_rank
FROM employees;


SELECT full_name, department, experience_years,
       DENSE_RANK() OVER (PARTITION BY department ORDER BY experience_years DESC) AS experience_rank
FROM employees;

