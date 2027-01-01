# CODE & QUERY | Day 05/30 — SQL INSERT (SQLite)

## Overview

Day 5 builds on Day 4's CREATE TABLE exercises. The focus is inserting data into existing tables, inserting multiple records, selecting destination columns, and understanding how SQLite handles defaults, NULL values, and duplicate primary keys.

## Topics covered

- INSERT INTO and VALUES
- Single-row and multiple-row insertion
- Explicit column lists and selective insertion
- DEFAULT and NULL values
- Primary-key constraints and duplicate-ID conflict handling
- Populating and verifying real-world database tables

## Programs

| No. | File | Purpose |
| --- | --- | --- |
| 00 | `00_database_setup.sql` | Create the required tables for Day 5 |
| 01 | `01_insert_single_record.sql` | Insert one employee |
| 02 | `02_insert_multiple_records.sql` | Insert several products |
| 03 | `03_insert_selected_columns.sql` | Insert selected employee columns |
| 04 | `04_populate_student_database.sql` | Populate the student table |
| 05 | `05_populate_electronics_inventory.sql` | Populate the electronics inventory |

## 00 — Database Setup

Create and open a new SQLite database named `day5.db` in the DAY-05 folder. Run the following setup script against that file before inserting records. SQLite does not use MySQL's CREATE DATABASE or USE statements.

```sql
CREATE TABLE IF NOT EXISTS students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    age INTEGER CHECK (age >= 18),
    department TEXT NOT NULL,
    email TEXT UNIQUE
);

CREATE TABLE IF NOT EXISTS employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department TEXT,
    salary REAL CHECK (salary >= 0),
    joining_date TEXT,
    employment_status TEXT DEFAULT 'Active'
);

CREATE TABLE IF NOT EXISTS products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT,
    price REAL NOT NULL CHECK (price >= 0),
    quantity INTEGER DEFAULT 0 CHECK (quantity >= 0)
);

CREATE TABLE IF NOT EXISTS electronic_components (
    component_id INTEGER PRIMARY KEY,
    component_name TEXT NOT NULL,
    component_type TEXT,
    operating_voltage REAL,
    quantity INTEGER DEFAULT 0 CHECK (quantity >= 0),
    datasheet BLOB
);
```

**Explanation:** Reusing the four relevant Day 4 schemas in a new database keeps the earlier database unchanged. CREATE TABLE creates the empty table structure; IF NOT EXISTS skips creation if the table already exists. It does not reset or modify an existing table.

Verify the tables:

```sql
SELECT name
FROM sqlite_master
WHERE type = 'table'
ORDER BY name;
```

Expected table names: electronic_components, employees, products, students.

## 01 — Insert a Single Record

```sql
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
```

### Explanation

- INSERT INTO identifies the destination table.
- The column list defines where the values will be stored.
- VALUES supplies one row in the same order as the column list.
- Strings use single quotation marks, while numerical values do not need quotes.
- ON CONFLICT(employee_id) DO NOTHING skips this insert if the primary-key value already exists.
- SELECT displays the table contents.

### Expected output on a fresh database

| employee_id | employee_name | department | salary | joining_date | employment_status |
| --- | --- | --- | --- | --- | --- |
| 101 | Harsha | Engineering | 35000 | 2027-01-01 | Active |

## 02 — Insert Multiple Records

```sql
INSERT INTO products (
    product_id,
    product_name,
    category,
    price,
    quantity
)
VALUES
    (1, 'Keyboard', 'Electronics', 799.50, 20),
    (2, 'Mouse', 'Electronics', 499.99, 35),
    (3, 'Notebook', 'Stationery', 50.00, 100),
    (4, 'Monitor', 'Electronics', 8500, 10)
ON CONFLICT(product_id) DO NOTHING;

SELECT * FROM products;
```

### Explanation

Each parenthesised group represents one row. Commas separate the rows, allowing several records to be inserted using a single statement. If a product ID already exists, that row is skipped, while other non-conflicting rows can still be inserted.

### Expected output

| product_id | product_name | category | price | quantity |
| --- | --- | --- | --- | --- |
| 1 | Keyboard | Electronics | 799.50 | 20 |
| 2 | Mouse | Electronics | 499.99 | 35 |
| 3 | Notebook | Stationery | 50.00 | 100 |
| 4 | Monitor | Electronics | 8500 | 10 |

## 03 — Insert into Selected Columns

```sql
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

SELECT * FROM employees;
```

### Explanation

The employee table has six columns, but only three are supplied during insertion.

- salary becomes NULL because no default value was defined.
- joining_date becomes NULL because no default value was defined.
- employment_status becomes 'Active' because the table defines DEFAULT 'Active'.

The explicit column list is useful when some data is not yet available or a default should be used. Required columns generally must be supplied unless a suitable default exists.

### Expected output after Programs 1 and 3

| employee_id | employee_name | department | salary | joining_date | employment_status |
| --- | --- | --- | --- | --- | --- |
| 101 | Harsha | Engineering | 35000 | 2027-01-01 | Active |
| 102 | Rahul | Development | NULL | NULL | Active |

## 04 — Populate a Student Database

```sql
INSERT INTO students (
    student_id,
    student_name,
    age,
    department,
    email
)
VALUES
    (1, 'Harsha', 22, 'ECE', 'harsha@example.com'),
    (2, 'Rahul', 21, 'CSE', 'rahul@example.com'),
    (3, 'Priya', 22, 'EEE', 'priya@example.com'),
    (4, 'Arjun', 23, 'MECH', 'arjun@example.com'),
    (5, 'Sneha', 21, 'ECE', 'sneha@example.com')
ON CONFLICT(student_id) DO NOTHING;

SELECT * FROM students;
```

### Explanation

This program inserts records into the student table while respecting the Day 4 schema. Student IDs must be unique, required names and departments cannot be NULL, and supplied emails must be unique. The illustrative adult student table rejects ages below 18.

### Expected output

| student_id | student_name | age | department | email |
| --- | --- | --- | --- | --- |
| 1 | Harsha | 22 | ECE | harsha@example.com |
| 2 | Rahul | 21 | CSE | rahul@example.com |
| 3 | Priya | 22 | EEE | priya@example.com |
| 4 | Arjun | 23 | MECH | arjun@example.com |
| 5 | Sneha | 21 | ECE | sneha@example.com |

The records and email addresses are fictional practice data. This schema could be expanded for attendance, examination results, and academic records.

## 05 — Populate an Electronics Inventory

```sql
INSERT INTO electronic_components (
    component_id,
    component_name,
    component_type,
    operating_voltage,
    quantity
)
VALUES
    (1, 'LED', 'Diode', 2.0, 50),
    (2, 'Zener Diode', 'Diode', 5.1, 25),
    (3, 'NE555', 'Integrated Circuit', 5.0, 15),
    (4, 'Arduino Uno', 'Microcontroller Board', 5.0, 5),
    (5, 'ESP32', 'Microcontroller', 3.3, 10)
ON CONFLICT(component_id) DO NOTHING;

SELECT * FROM electronic_components;
```

### Explanation

This program populates an electronics laboratory inventory with component names, categories, illustrative voltage values and quantities. The datasheet column is omitted, so SQLite assigns NULL because no default was defined.

### Expected output

| component_id | component_name | component_type | operating_voltage | quantity | datasheet |
| --- | --- | --- | --- | --- | --- |
| 1 | LED | Diode | 2.0 | 50 | NULL |
| 2 | Zener Diode | Diode | 5.1 | 25 | NULL |
| 3 | NE555 | Integrated Circuit | 5.0 | 15 | NULL |
| 4 | Arduino Uno | Microcontroller Board | 5.0 | 5 | NULL |
| 5 | ESP32 | Microcontroller | 3.3 | 10 | NULL |

Voltage values are example inventory entries, not complete component operating specifications.

## Troubleshooting — Duplicate primary keys

A common error when repeatedly executing INSERT programs is:

```text
UNIQUE constraint failed: employees.employee_id
```

This means a row with that employee ID already exists in the connected database. Verify the existing record first:

```sql
SELECT * FROM employees
WHERE employee_id = 101;
```

The Day 5 programs use the SQLite UPSERT conflict clause:

```sql
ON CONFLICT(employee_id) DO NOTHING
```

It is placed after VALUES and before the statement's final semicolon. It skips a duplicate employee ID without overwriting or deleting an existing row. The other programs use the corresponding product_id, student_id or component_id.

**Important:** This clause does not correct existing records, suppress unrelated UNIQUE constraints (such as a duplicate email with a different student ID), or prevent NOT NULL and CHECK violations. It requires SQLite 3.24.0 or later. Expected results assume a fresh correctly structured practice database with the sample data; a previous run with different values may display different records. Numerical formatting and NULL display may vary between SQL clients. SELECT without ORDER BY does not guarantee row order.

## How to run in VS Code

1. Open your SQL repository and DAY-05 folder.
2. Create and open the new day5.db file using your SQLite extension.
3. Open 00_database_setup.sql, select its entire contents, and run the query against day5.db.
4. Refresh SQLite Explorer and verify that all four tables exist.
5. Open and run each numbered SQL program in order against the same database.
6. Verify the output using the final SELECT statements.

The setup and insertion scripts can be executed again without duplicate primary-key errors for the supplied sample records.

## Common errors

| Error | Meaning / solution |
| --- | --- |
| no such table | Run the setup script against the correct database first |
| UNIQUE constraint failed | Check if a key or email already exists; use the appropriate targeted conflict clause when suitable |
| NOT NULL constraint failed | Supply missing required values |
| CHECK constraint failed | Ensure supplied values satisfy the table rules |
| Column/value count mismatch | Match the number and order of values to the stated column list |

## Learning outcomes

By completing these exercises, I practise inserting single and multiple records, inserting into chosen columns, understanding default and NULL values, respecting database constraints, and managing duplicate-key conflicts.

---

Part of my 30-day multidisciplinary learning journey — **CODE & QUERY**.
