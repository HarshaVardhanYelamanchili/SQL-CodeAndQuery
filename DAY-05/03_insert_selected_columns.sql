-- Insert values into selected columns
INSERT INTO employees (
    employee_id,
    employee_name,
    department
)
VALUES (
    102,
    'Rahul',
    'Development'
)
ON CONFLICT(employee_id) DO NOTHING;

-- Display all records
SELECT * FROM employees;