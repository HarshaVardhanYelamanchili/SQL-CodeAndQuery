-- DDL: Create a table
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT,
    salary INTEGER
);

-- DML: Insert records
INSERT INTO employees VALUES
(1, 'Harsha', 30000),
(2, 'Rahul', 25000);

-- DQL: Retrieve records
SELECT * FROM employees;

-- TCL: Begin a transaction
BEGIN TRANSACTION;

-- DML: Update a record
UPDATE employees
SET salary = 35000
WHERE employee_id = 1;

-- TCL: Save the changes
COMMIT;

-- DQL: Display final records
SELECT * FROM employees;