INSERT INTO employees (
    employee_id,
    employee_name,
    department,
    salary,
    joining_date,
    employment_status
)
VALUES (
    101,
    'Harsha',
    'Engineering',
    35000,
    '2027-01-01',
    'Active'
)
ON CONFLICT(employee_id) DO NOTHING;

SELECT * FROM employees;