CREATE TABLE Employees (
    emp_id INTEGER,
    emp_name varchar,
    dept_id INTEGER,
    manager_id INTEGER
);
INSERT INTO Employees
VALUES
(1, 'Arun', 101, NULL),
(2, 'Priya', 102, 1),
(3, 'Kumar', 101, 1),
(4, 'Divya', 103, 2),
(5, 'Ravi', NULL, 1);

CREATE TABLE Departments (
    dept_id INTEGER,
    dept_name TEXT
);
INSERT INTO Departments VALUES
(101, 'HR'),
(102, 'IT'),
(103, 'Finance'),
(104, 'Marketing');
select * from Employees;
select * from Departments;

SELECT *
FROM Employees e
INNER JOIN Departments d
ON e.dept_id = d.dept_id;

SELECT *
FROM Employees e
RIGHT JOIN Departments d
ON e.dept_id = d.dept_id;

SELECT *
FROM Employees e
LEFT JOIN Departments d
ON e.dept_id = d.dept_id;

SELECT *
FROM Employees e
FULL OUTER JOIN Departments d
ON e.dept_id = d.dept_id;

SELECT e.emp_name, d.dept_name
FROM Employees e
JOIN Departments d
ON e.dept_id = d.dept_id;

SELECT DISTINCT e.emp_name, d.dept_name
FROM Employees e
JOIN Departments d
ON e.dept_id = d.dept_id;

SELECT
    e.emp_name AS Employee,
    m.emp_name AS Manager
FROM Employees e
LEFT JOIN Employees m
ON e.manager_id = m.emp_id;
