-- ===============================
-- Create Department & Employee Tables
-- ===============================

CREATE TABLE Department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);

CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(50),
    salary DECIMAL(10,2),
    dept_id INT,
    manager_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id)
);

-- ===============================
-- Insert Sample Data
-- ===============================

INSERT INTO Department (dept_id, dept_name) VALUES
(10, 'HR'),
(20, 'Finance'),
(30, 'IT'),
(40, 'Sales');

INSERT INTO Employee (emp_id, emp_name, salary, dept_id, manager_id) VALUES
(1, 'Ali',    4000, 10, 101),
(2, 'Sara',   4500, 10, 101),
(3, 'Omar',   5000, 20, 102),
(4, 'Huda',   6000, 20, 103),
(5, 'Khalid', 5500, 30, 103),
(6, 'Noor',   4800, 30, 103),
(7, 'Mona',   5200, 30, 104),
(8, 'Zaid',   4700, 40, 105),
(9, 'Lina',   4300, 40, 105);

-- ===============================
-- Queries
-- ===============================

-- 1) Number of employees in each department
SELECT dept_id, COUNT(*) AS num_employees
FROM Employee
GROUP BY dept_id;

-- 2) Total salary paid in each department
SELECT dept_id, SUM(salary) AS total_salary
FROM Employee
GROUP BY dept_id;

-- 3) Number of employees and total salary per department
SELECT dept_id,
       COUNT(*) AS num_employees,
       SUM(salary) AS total_salary
FROM Employee
GROUP BY dept_id;

-- 4) Department code and total salary (only for manager_id = 103)
SELECT dept_id, SUM(salary) AS total_salary
FROM Employee
WHERE manager_id = 103
GROUP BY dept_id;

-- 5) Departments with more than 2 employees
SELECT dept_id, COUNT(*) AS num_employees
FROM Employee
GROUP BY dept_id
HAVING COUNT(*) > 2;
