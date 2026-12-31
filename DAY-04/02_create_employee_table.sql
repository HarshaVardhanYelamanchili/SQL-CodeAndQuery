CREATE TABLE IF NOT EXISTS employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department TEXT,
    salary REAL CHECK (salary >= 0),
    joining_date TEXT,
    employment_status TEXT DEFAULT 'Active'
);

PRAGMA table_info(employees);