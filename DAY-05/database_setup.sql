-- Create student table
CREATE TABLE IF NOT EXISTS students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT NOT NULL,
    age INTEGER CHECK (age >= 18),
    department TEXT NOT NULL,
    email TEXT UNIQUE
);

-- Create employee table
CREATE TABLE IF NOT EXISTS employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department TEXT,
    salary REAL CHECK (salary >= 0),
    joining_date TEXT,
    employment_status TEXT DEFAULT 'Active'
);

-- Create product table
CREATE TABLE IF NOT EXISTS products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT,
    price REAL NOT NULL CHECK (price >= 0),
    quantity INTEGER DEFAULT 0 CHECK (quantity >= 0)
);

-- Create electronics component table
CREATE TABLE IF NOT EXISTS electronic_components (
    component_id INTEGER PRIMARY KEY,
    component_name TEXT NOT NULL,
    component_type TEXT,
    operating_voltage REAL,
    quantity INTEGER DEFAULT 0 CHECK (quantity >= 0),
    datasheet BLOB
);