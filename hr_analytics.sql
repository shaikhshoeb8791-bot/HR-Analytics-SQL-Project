CREATE DATABASE IF NOT EXISTS hr_analytics;
USE hr_analytics;

DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(100) NOT NULL,
    department_id INT,
    job_title VARCHAR(100),
    hire_date DATE,
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

CREATE TABLE salaries (
    salary_id INT PRIMARY KEY,
    employee_id INT,
    salary DECIMAL(10,2),
    salary_date DATE,
    FOREIGN KEY (employee_id)
        REFERENCES employees(employee_id)
);

SHOW TABLES;


USE hr_analytics;
INSERT INTO departments (department_id, department_name) VALUES
(1, 'IT'),
(2, 'HR'),
(3, 'Finance'),
(4, 'Marketing'),
(5, 'Sales'),
(6, 'Operations'),
(7, 'Data Analytics'),
(8, 'Customer Support'),
(9, 'Research & Development'),
(10, 'Administration');

SELECT * FROM departments;

USE hr_analytics;

INSERT INTO employees 
(employee_id, employee_name, department_id, job_title, hire_date)
VALUES 
(101, 'Aarav Sharma', 1, 'Software Engineer', '2022-01-15'),
(102, 'Riya patil', 2, 'HR Executive', '2021-06-10'),
(103, 'Aditya Kulkarni', 3, 'Financial Analyst', '2023-02-20'),
(104, 'Sneha Joshi', 4, 'Marketing Executive', '2022-08-12'),
(105, 'Rahul Deshmukh' ,5, 'Sales Executive', '2021-11-05'),
(106, 'Priya More', 6, 'Operation Executive', '2023-04-18'),
(107, 'Aman Shaikh', 7, 'Data Analyst', '2022-03-25'),
(108, 'Neha Pawar', 8, 'Support Executive', '2021-09-14'),
(109, 'Rohan Jadhav', 9, 'Research Analyst', '2023-01-10'),
(110, 'Anjali Singh', 10, 'Admin Executive', '2022-05-22'),
(111, 'Vikas Chavan', 1, 'System Engineer', '2020-07-19'),
(112, 'Pooja Shinde', 2, 'HR Manager', '2019-03-11'),
(113, 'Kunal Yadav', 3, 'Accountant', '2022-10-03'),
(114, 'Simran Khan', 4, 'Marketing Analyst', '2023-06-15'),
(115, 'Nikhil Wagh', 5, 'Sales Manager', '2020-12-01'),
(116, 'Komal Thakur', 6, 'Operations Manager', '2019-08-27'),
(117, 'Sahil Khan', 7, 'Senior Data Analyst', '2020-04-13'),
(118, 'Isha Verma', 8, 'Customer Support Lead', '2021-02-08'),
(119, 'Omkar Patil', 9, 'Research Scientist', '2022-07-30'),
(120, 'Meera Desai', 10, 'Administration Manager', '2019-11-18');

SELECT * FROM employees;
 
USE hr_analytics;

INSERT INTO salaries
(salary_id , employee_id , salary, salary_date)
VALUES 
(1, 101, 65000, '2025-01-01'),
(2, 102, 45000, '2025-01-01'),
(3, 103, 55000, '2025-01-01'),
(4, 104, 48000, '2025-01-01'),
(5, 105, 52000, '2025-01-01'),
(6, 106, 50000, '2025-01-01'),
(7, 107, 70000, '2025-01-01'),
(8, 108, 42000, '2025-01-01'),
(9, 109, 60000, '2025-01-01'),
(10, 110, 40000, '2025-01-01'),
(11, 111, 75000, '2025-01-01'),
(12, 112, 80000, '2025-01-01'),
(13, 113, 58000, '2025-01-01'),
(14, 114, 62000, '2025-01-01'),
(15, 115, 85000, '2025-01-01'),
(16, 116, 78000, '2025-01-01'),
(17, 117, 90000, '2025-01-01'),
(18, 118, 55000, '2025-01-01'),
(19, 119, 95000, '2025-01-01'),
(20, 120, 72000, '2025-01-01');

SELECT * FROM salaries;



SELECT
    e.employee_id,
    e.employee_name,
    d.department_name,
    e.job_title,
    s.salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN salaries s
    ON e.employee_id = s.employee_id;
 
 
 
SELECT
    d.department_name,
    AVG(s.salary) AS average_salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN salaries s
    ON e.employee_id = s.employee_id
GROUP BY d.department_name;



SELECT
    e.employee_id,
    e.employee_name,
    d.department_name,
    e.job_title,
    s.salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN salaries s
    ON e.employee_id = s.employee_id
WHERE s.salary > (
    SELECT AVG(s2.salary)
    FROM employees e2
    JOIN salaries s2
        ON e2.employee_id = s2.employee_id
    WHERE e2.department_id = e.department_id
);


SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count,
    ROUND(AVG(s.salary), 2) AS average_salary,
    MAX(s.salary) AS highest_salary,
    MIN(s.salary) AS lowest_salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN salaries s
    ON e.employee_id = s.employee_id
GROUP BY d.department_name;


CREATE VIEW payroll_summary AS
SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count,
    ROUND(AVG(s.salary), 2) AS average_salary,
    MAX(s.salary) AS highest_salary,
    MIN(s.salary) AS lowest_salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN salaries s
    ON e.employee_id = s.employee_id
GROUP BY d.department_name;
    
SELECT * FROM payroll_summary;



SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count,
    SUM(s.salary) AS total_payroll,
    ROUND(AVG(s.salary), 2) AS average_salary,
    MAX(s.salary) AS highest_salary,
    MIN(s.salary) AS lowest_salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN salaries s
    ON e.employee_id = s.employee_id
GROUP BY d.department_name;



SELECT
    d.department_name,
    ROUND(AVG(s.salary), 2) AS average_salary
FROM employees e
JOIN departments d
    ON e.department_id = d.department_id
JOIN salaries s
    ON e.employee_id = s.employee_id
GROUP BY d.department_name
HAVING AVG(s.salary) > (
    SELECT AVG(salary)
    FROM salaries
);

select 
   e.employee_id,
   e.employee_name, 
   d.department_name,
   s.salary,
   RANK() OVER(
		order BY s.salary desc 
        ) as salary_rank
	from employees e 
    join department  d 
    ON e.department_id = d.department_id 
join salaries s 
	on e.employee_id = s.employee_id;

##department wise salary ranking 

select 
    e.employee_name, 
    d.department_name, 
    s.salary, 
    rank() over( 
       partition by d.department_name
       order by s.salary desc 
       ) as department_rank 
from employees e 
join department d 
    on e.department_id = d.department_id 
join salaries s 
on e.employee_id = s.employee_id; 

select 
e.employee_id, 
e.employee_name,
d.deparment_name, 
s.salary,
rank () over ( 
     partition by d.department_name, 
     order by s.salary desc 
     ) 

  


