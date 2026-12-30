CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT,
    designation TEXT,
    salary REAL,
    joining_date TEXT
);

INSERT INTO employees VALUES
(101, 'Arjun', 'Engineer', 35000.50, '2026-01-10'),
(102, 'Sneha', 'Analyst', 40000.00, '2026-02-15'),
(103, 'Rahul', 'Developer', 45000.75, '2026-03-20');

SELECT * FROM employees;