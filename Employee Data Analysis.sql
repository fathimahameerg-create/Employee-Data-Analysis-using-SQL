-- ===============================
-- STEP 1: CREATE TABLE
-- ===============================

DROP TABLE IF EXISTS employees;

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    name TEXT,
    department TEXT,
    salary INTEGER,
    hire_date DATE
);

-- ===============================
-- STEP 2: INSERT INITIAL DATA
-- ===============================

INSERT INTO employees (employee_id, name, department, salary, hire_date) VALUES
(1,'Alice','Engineering',95000,'2020-05-10'),
(2,'Bob','Sales',72000,'2019-03-15'),
(3,'Carol','Marketing',88000,'2021-07-22'),
(4,'David','Finance',99000,'2018-11-01'),
(5,'Emma','HR',60000,'2022-01-10'),
(6,'Frank','Operations',75000,'2020-09-05'),
(7,'Grace','Engineering',120000,'2017-06-19'),
(8,'Henry','Sales',68000,'2023-02-14'),
(9,'Ivy','Marketing',91000,'2021-10-11'),
(10,'Jack','Finance',105000,'2016-12-25'),
(11,'Kiran','Engineering',87000,'2020-08-12'),
(12,'Latha','Sales',65000,'2019-05-30'),
(13,'Manoj','Marketing',93000,'2022-03-18'),
(14,'Nisha','Finance',110000,'2017-04-09'),
(15,'Omar','HR',58000,'2021-06-01'),
(16,'Priya','Operations',77000,'2020-02-20'),
(17,'Qadir','Engineering',99000,'2018-09-23'),
(18,'Riya','Sales',71000,'2022-07-15'),
(19,'Sahil','Marketing',86000,'2019-11-11'),
(20,'Tina','Finance',102000,'2015-01-01');

-- ===============================
-- STEP 3: AUTO-GENERATE MORE DATA
-- ===============================

INSERT INTO employees (employee_id, name, department, salary, hire_date)
SELECT 
    gs,
    'Employee_' || gs,
    (ARRAY['Engineering','Sales','Marketing','Finance','HR','Operations'])[floor(random()*6)+1],
    (random()*70000 + 50000)::INTEGER,
    DATE '2015-01-01' + (random()*3000)::INTEGER
FROM generate_series(21,100) AS gs;

-- ===============================
-- TASK 1: BASIC QUERYING
-- ===============================

-- 1. Marketing employees
SELECT * FROM employees
WHERE department = 'Marketing';

-- 2. Salary > 90,000
SELECT name, department, salary
FROM employees
WHERE salary > 90000;

-- 3. Sales OR Finance
SELECT * FROM employees
WHERE department IN ('Sales', 'Finance');

-- ===============================
-- TASK 2: SORTING & LIMITING
-- ===============================

-- Top 5 highest paid
SELECT *
FROM employees
ORDER BY salary DESC
LIMIT 5;

-- 3 recent Engineering hires
SELECT *
FROM employees
WHERE department = 'Engineering'
ORDER BY hire_date DESC
LIMIT 3;

-- Oldest employee (>70k, not HR)
SELECT *
FROM employees
WHERE salary > 70000
AND department <> 'HR'
ORDER BY hire_date ASC
LIMIT 1;

-- ===============================
-- TASK 3: CALCULATED FIELDS
-- ===============================

-- Monthly salary
SELECT name, salary, salary/12.0 AS monthly_pay
FROM employees
WHERE salary > 60000;

-- Finance report
SELECT 
    name AS employee_name,
    salary AS annual_salary,
    salary/12.0 AS monthly_salary
FROM employees
WHERE department = 'Finance'
ORDER BY salary DESC;