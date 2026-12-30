# Day 03 — Tables and SQL Data Types

## Code & Query | 30 Days of Python × SQL

**Track:** SQL  
**Day:** 03/30  
**Author:** Harsha Vardhan Yelamanchili  
**Database Engine:** SQLite  

---

## 1. Learning Objectives

- Understand how tables are designed in relational databases.
- Identify columns, rows and primary keys.
- Design student, employee and product inventory tables.
- Select suitable data types for different real-world values.
- Understand SQLite storage classes and column type affinity.
- Inspect a table's structure using PRAGMA table_info().
- Verify the stored type of a value using typeof().

---

## 2. Introduction to Tables and Data Types

A table is a structured collection of related data, organized into rows and columns.

| Component | Meaning |
|---|---|
| Table | A collection of related records |
| Row | One individual record |
| Column | A named attribute of the record |
| Primary key | A column or combination of columns that uniquely identifies a record |
| Schema | The definition of the database structure |

### SQLite Storage Classes

SQLite has five storage classes:

| Storage Class | Purpose | Example |
|---|---|---|
| NULL | Absence of a value | `NULL` |
| INTEGER | Whole-number values | `22` |
| REAL | Floating-point numeric values | `8.5` |
| TEXT | Character data | `'Harsha'` |
| BLOB | Raw binary data | `X'48656C6C6F'` |

### Type Affinity

SQLite normally uses flexible typing. A declared column type such as INTEGER, REAL or TEXT gives the column a preferred type affinity, rather than guaranteeing that every value stored has that exact storage class. SQLite may convert compatible values automatically. Other constraints and STRICT tables can impose additional restrictions.

SQLite does not have separate storage classes for Boolean or date/time values. Boolean values are commonly represented by integers 0 and 1; dates can be stored as ISO-formatted TEXT values, among other supported representations.

---

## 3. Database Setup

**Database:** day3.db  
**Database Engine:** SQLite  
**Folder:** DAY-03

### Objective

Create an empty practice database and execute the Day 03 table-design programs within it.

### Execution Steps

1. Open the SQL-CodeAndQuery repository in VS Code.
2. Open or create the DAY-03 folder.
3. Create an empty file named day3.db.
4. Press Ctrl + Shift + P and select SQLite: Open Database.
5. Select day3.db.
6. Open the required SQL program.
7. Select SQLite: Use Database and choose day3.db.
8. Select SQLite: Run Query to execute the program.

The five programs each create their own table, so no separate database_setup.sql script is required for these examples.

SQLite uses database files; CREATE DATABASE and USE are not supported SQLite statements.

---

## 4. Program 01 — Design a Student Table

**Filename:** [01_student_table.sql](01_student_table.sql)

### Objective

Design a table to store student identification, names, ages, departments and CGPA.

### Source Code

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT,
    age INTEGER,
    department TEXT,
    cgpa REAL
);

INSERT INTO students VALUES
    (1, 'Harsha', 22, 'ECE', 8.5),
    (2, 'Rahul', 21, 'CSE', 9.2),
    (3, 'Priya', 22, 'EEE', 8.8);

SELECT * FROM students;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE students` | Creates a table named students. |
| `student_id INTEGER PRIMARY KEY` | Creates a unique integer identifier for each student. |
| `student_name TEXT` | Declares a column for names. |
| `age INTEGER` | Declares a column for whole-number ages. |
| `department TEXT` | Declares a column for department names or codes. |
| `cgpa REAL` | Declares a column suited to decimal CGPA values. |
| `INSERT INTO students VALUES` | Inserts records into the table in the declared column order. |
| First tuple | Inserts Harsha's sample student record. |
| Second tuple | Inserts Rahul's sample student record. |
| Third tuple | Inserts Priya's sample student record. |
| `SELECT * FROM students` | Retrieves all columns and rows from the table. |

### Execution Process

1. Define five columns with appropriate declared types.
2. Assign student_id as the primary key.
3. Insert three example student records.
4. Retrieve the records with SELECT.

### Expected Output

| student_id | student_name | age | department | cgpa |
|---:|---|---:|---|---:|
| 1 | Harsha | 22 | ECE | 8.5 |
| 2 | Rahul | 21 | CSE | 9.2 |
| 3 | Priya | 22 | EEE | 8.8 |

The sample values are practice data.

### Real-World Application

School and college student information systems, examination databases and academic performance tracking.

### Key Takeaway

A table's declared column types should reflect the kind of information it is intended to store.

---

## 5. Program 02 — Design an Employee Table

**Filename:** [02_employee_table.sql](02_employee_table.sql)

### Objective

Design an employee table containing identification, names, designations, salaries and joining dates.

### Source Code

```sql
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
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE employees` | Creates the employees table. |
| `employee_id INTEGER PRIMARY KEY` | Identifies every employee using a unique integer key. |
| `employee_name TEXT` | Declares a column for employee names. |
| `designation TEXT` | Declares a column for job titles. |
| `salary REAL` | Declares a column suited to fractional numerical values. |
| `joining_date TEXT` | Stores date representations as text using YYYY-MM-DD format. |
| `INSERT INTO employees VALUES` | Inserts the sample employees in table-column order. |
| Date strings | Represent the joining dates of each sample employee. |
| `SELECT * FROM employees` | Retrieves the employee records. |

### Execution Process

1. Define the employee table's schema.
2. Assign an appropriate type for each column.
3. Insert three sample employee records.
4. Retrieve the resulting records.

### Expected Output

| employee_id | employee_name | designation | salary | joining_date |
|---:|---|---|---:|---|
| 101 | Arjun | Engineer | 35000.5 | 2026-01-10 |
| 102 | Sneha | Analyst | 40000.0 | 2026-02-15 |
| 103 | Rahul | Developer | 45000.75 | 2026-03-20 |

### Important Observation

SQLite can store dates as ISO-formatted TEXT. The declared type TEXT alone does not validate whether a string is a genuine calendar date.

REAL is useful for this learning example. In systems needing exact currency arithmetic, storing amounts in the smallest currency unit as INTEGER is often preferable to floating-point values.

### Real-World Application

Employee management systems, payroll records and human resource databases.

### Key Takeaway

Proper table design considers both the kind of value and how that value will be used later.

---

## 6. Program 03 — Design a Product Inventory Table

**Filename:** [03_product_inventory.sql](03_product_inventory.sql)

### Objective

Create a product inventory table that stores product details, prices and available quantities.

### Source Code

```sql
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    price REAL,
    quantity INTEGER
);

INSERT INTO products VALUES
    (1, 'Keyboard', 'Electronics', 799.50, 20),
    (2, 'Mouse', 'Electronics', 499.99, 35),
    (3, 'Notebook', 'Stationery', 50.00, 100);

SELECT * FROM products;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE products` | Defines a table for inventory records. |
| `product_id INTEGER PRIMARY KEY` | Assigns each product a unique integer identifier. |
| `product_name TEXT` | Declares a column for product names. |
| `category TEXT` | Declares a column for product classifications. |
| `price REAL` | Declares a column suited to prices with fractional values. |
| `quantity INTEGER` | Declares a column suited to whole-number quantities. |
| `INSERT INTO products VALUES` | Inserts three sample products. |
| Values within each tuple | Correspond to product ID, name, category, price and quantity. |
| `SELECT * FROM products` | Retrieves all inventory records. |

### Execution Process

1. Determine which attributes each product needs.
2. Choose declared types for those attributes.
3. Insert three sample products.
4. Query the complete product table.

### Expected Output

| product_id | product_name | category | price | quantity |
|---:|---|---|---:|---:|
| 1 | Keyboard | Electronics | 799.5 | 20 |
| 2 | Mouse | Electronics | 499.99 | 35 |
| 3 | Notebook | Stationery | 50.0 | 100 |

### Important Observation

A product's quantity is usually a discrete count, whereas its price may include fractional amounts. For exact financial calculations, a real inventory application may store currency values as integer minor units.

### Real-World Application

Retail stores, warehouse inventory systems and electronic-component management.

### Key Takeaway

Different attributes within the same table can require different data types.

---

## 7. Program 04 — Assign Appropriate Data Types

**Filename:** [04_assign_data_types.sql](04_assign_data_types.sql)

### Objective

Design an electronic components table and inspect the declared data types of its columns.

### Source Code

```sql
CREATE TABLE electronic_components (
    component_id INTEGER PRIMARY KEY,
    component_name TEXT,
    voltage REAL,
    quantity INTEGER,
    is_available INTEGER
);

INSERT INTO electronic_components VALUES
    (1, 'LED', 2.0, 50, 1),
    (2, 'Zener Diode', 5.1, 25, 1),
    (3, 'Voltage Regulator', 12.0, 0, 0);

SELECT * FROM electronic_components;

PRAGMA table_info(electronic_components);
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE electronic_components` | Creates a table for the electronics inventory. |
| `component_id INTEGER PRIMARY KEY` | Assigns a unique identifier to each component. |
| `component_name TEXT` | Stores the component's name. |
| `voltage REAL` | Declares a column suited to voltages with decimal values. |
| `quantity INTEGER` | Declares a column suited to component counts. |
| `is_available INTEGER` | Stores a Boolean-style availability flag: 1 for available and 0 for unavailable. |
| `INSERT INTO electronic_components VALUES` | Inserts three sample electronic components. |
| `SELECT * FROM electronic_components` | Retrieves the inserted components. |
| `PRAGMA table_info(electronic_components)` | Retrieves the metadata of the specified table. |

### Execution Process

1. Identify the attributes required for an electronics inventory.
2. Select declared types according to each attribute's purpose.
3. Insert sample electronic component records.
4. Retrieve all records.
5. Inspect the schema using PRAGMA table_info().

### Expected Output — Component Records

| component_id | component_name | voltage | quantity | is_available |
|---:|---|---:|---:|---:|
| 1 | LED | 2.0 | 50 | 1 |
| 2 | Zener Diode | 5.1 | 25 | 1 |
| 3 | Voltage Regulator | 12.0 | 0 | 0 |

### Expected Output — Table Structure

| cid | name | type | notnull | dflt_value | pk |
|---:|---|---|---:|---|---:|
| 0 | component_id | INTEGER | 0 | NULL | 1 |
| 1 | component_name | TEXT | 0 | NULL | 0 |
| 2 | voltage | REAL | 0 | NULL | 0 |
| 3 | quantity | INTEGER | 0 | NULL | 0 |
| 4 | is_available | INTEGER | 0 | NULL | 0 |

### Understanding the Metadata

| Field | Meaning |
|---|---|
| cid | Zero-based position of the column in this table |
| name | Column name |
| type | Declared column type |
| notnull | Whether the metadata reports a NOT NULL constraint |
| dflt_value | Default-value expression, if present |
| pk | Position within the primary key; 0 if not part of it |

### Important Observation

SQLite commonly represents Boolean values with 0 and 1. The INTEGER declaration by itself does not restrict values to those two numbers; a CHECK constraint could enforce that rule.

PRAGMA table_info() reports the declared schema, not necessarily the storage class of every individual value.

### Real-World Application

Managing electronics laboratory components, engineering inventory and equipment availability.

### Key Takeaway

Good data-type selection connects the database structure with the real-world meaning of each attribute.

---

## 8. Program 05 — Differentiate SQLite Data Types

**Filename:** [05_sqlite_data_types.sql](05_sqlite_data_types.sql)

### Objective

Store INTEGER, REAL, TEXT and BLOB values in a table and verify their actual storage classes using typeof().

### Source Code

```sql
CREATE TABLE datatype_demo (
    integer_value INTEGER,
    real_value REAL,
    text_value TEXT,
    blob_value BLOB
);

INSERT INTO datatype_demo VALUES
    (100, 25.75, 'Hello SQLite', X'48656C6C6F');

SELECT * FROM datatype_demo;

SELECT
    typeof(integer_value) AS integer_type,
    typeof(real_value) AS real_type,
    typeof(text_value) AS text_type,
    typeof(blob_value) AS blob_type
FROM datatype_demo;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE datatype_demo` | Creates a table for demonstrating SQLite data types. |
| `integer_value INTEGER` | Declares an integer-affinity column for whole numbers. |
| `real_value REAL` | Declares a real-affinity column for floating-point numbers. |
| `text_value TEXT` | Declares a text-affinity column for character data. |
| `blob_value BLOB` | Declares a column suited to raw bytes. |
| `100` | An integer literal. |
| `25.75` | A real-number literal. |
| `'Hello SQLite'` | A text string literal. |
| `X'48656C6C6F'` | A hexadecimal BLOB literal representing five bytes. |
| `SELECT * FROM datatype_demo` | Retrieves the inserted values. |
| `typeof(integer_value)` | Returns the actual storage class of the selected integer value. |
| `typeof(real_value)` | Returns the storage class of the real value. |
| `typeof(text_value)` | Returns the storage class of the text value. |
| `typeof(blob_value)` | Returns the storage class of the binary value. |
| `AS` | Assigns a descriptive alias to each output column. |

### Execution Process

1. Create a table with four differently declared column types.
2. Insert one row containing four kinds of values.
3. Retrieve the row.
4. Inspect each stored value using typeof().
5. Compare the reported storage classes.

### Expected Output — Stored Values

| integer_value | real_value | text_value | blob_value |
|---:|---:|---|---|
| 100 | 25.75 | Hello SQLite | 48656C6C6F (hexadecimal representation) |

A SQLite client may display a BLOB as hexadecimal, raw bytes, a placeholder or another tool-specific representation.

### Expected Output — Storage Classes

| integer_type | real_type | text_type | blob_type |
|---|---|---|---|
| integer | real | text | blob |

### Understanding the BLOB Value

| Hexadecimal byte | ASCII character |
|---|---|
| 48 | H |
| 65 | e |
| 6C | l |
| 6C | l |
| 6F | o |

The BLOB contains the bytes corresponding to Hello, but it is stored as binary data rather than a TEXT string.

### Important Observation

SQLite has a fifth storage class, NULL, which is not included in this particular four-value exercise. typeof(NULL) returns the string 'null'.

The typeof() function inspects the storage class of a value. This is different from PRAGMA table_info(), which describes the columns' declared types.

### Real-World Application

Working with mixed data, sensor information, numerical measurements, text records and binary data.

### Key Takeaway

Understanding SQLite storage classes and declared types helps us design databases and verify how values are actually stored.

---

## 9. SQL Keywords and Concepts Covered

| Keyword / Concept | Purpose |
|---|---|
| CREATE TABLE | Define a new table |
| PRIMARY KEY | Uniquely identify records |
| INTEGER | Represent whole-number values and integer affinity |
| REAL | Represent floating-point values and real affinity |
| TEXT | Represent character data and text affinity |
| BLOB | Represent binary data |
| NULL | Represent an absent value |
| INSERT INTO | Insert records |
| VALUES | Specify inserted row values |
| SELECT * | Retrieve all columns |
| PRAGMA table_info() | Inspect declared column metadata |
| typeof() | Inspect a value's actual SQLite storage class |
| AS | Assign an output alias |

---

## 10. Execution Instructions

1. Open or create day3.db in DAY-03.
2. Connect each SQL file to day3.db using SQLite: Use Database.
3. Execute Programs 01–05 individually using SQLite: Run Query.
4. Use the SQLite results tab to review the output.
5. Refresh SQLite Explorer to inspect the newly created tables.

### Running an Existing Program Again

These sample programs use CREATE TABLE without IF NOT EXISTS and plain INSERT statements. They are designed for a fresh Day 03 practice database or for execution once per table. Re-running the entire program against an existing database can produce a table-already-exists or duplicate-primary-key error.

To review existing records without changing them, run just the SELECT, PRAGMA or typeof() statement. Use a new practice database for a complete repeat of the examples.

The row orders in the tables above are illustrative. Use ORDER BY when a specific output order is required. SQLite's display formatting for numbers and binary values can vary by client.

---

## 11. Programs

| No. | Program | Concepts |
|---|---|---|
| 01 | [Student Table](01_student_table.sql) | Table Design, Primary Key, INTEGER, TEXT, REAL |
| 02 | [Employee Table](02_employee_table.sql) | Employee Schema, Date Representation |
| 03 | [Product Inventory](03_product_inventory.sql) | Inventory Design, Numeric Types |
| 04 | [Assign Data Types](04_assign_data_types.sql) | Electronics Inventory, Boolean Representation, Schema Inspection |
| 05 | [SQLite Data Types](05_sqlite_data_types.sql) | Storage Classes, BLOB, typeof() |

---

## 12. Tools and Technologies

- SQL
- SQLite
- Visual Studio Code
- SQLite Extension
- Git
- GitHub

---

## 13. Daily Learning Summary

Day 03 focuses on designing relational tables and choosing appropriate data types based on the meaning of real-world information. The exercises cover student records, employee records, inventory management and the storage classes supported by SQLite.

These concepts establish the foundation for creating tables reliably and understanding more advanced constraints and data manipulation operations.

## 14. Coming Up Next

**Day 04 — CREATE TABLE**

Creating structured tables and understanding table-definition syntax in greater detail.

---

**Code & Query — 30 Days of Python × SQL**

**Learn · Implement · Share**

#CodeAndQuery30
# Day 03 — Tables and SQL Data Types

## Code & Query | 30 Days of Python × SQL

**Track:** SQL  
**Day:** 03/30  
**Author:** Harsha Vardhan Yelamanchili  
**Database Engine:** SQLite  

---

## 1. Learning Objectives

- Understand how tables are designed in relational databases.
- Identify columns, rows and primary keys.
- Design student, employee and product inventory tables.
- Select suitable data types for different real-world values.
- Understand SQLite storage classes and column type affinity.
- Inspect a table's structure using PRAGMA table_info().
- Verify the stored type of a value using typeof().

---

## 2. Introduction to Tables and Data Types

A table is a structured collection of related data, organized into rows and columns.

| Component | Meaning |
|---|---|
| Table | A collection of related records |
| Row | One individual record |
| Column | A named attribute of the record |
| Primary key | A column or combination of columns that uniquely identifies a record |
| Schema | The definition of the database structure |

### SQLite Storage Classes

SQLite has five storage classes:

| Storage Class | Purpose | Example |
|---|---|---|
| NULL | Absence of a value | `NULL` |
| INTEGER | Whole-number values | `22` |
| REAL | Floating-point numeric values | `8.5` |
| TEXT | Character data | `'Harsha'` |
| BLOB | Raw binary data | `X'48656C6C6F'` |

### Type Affinity

SQLite normally uses flexible typing. A declared column type such as INTEGER, REAL or TEXT gives the column a preferred type affinity, rather than guaranteeing that every value stored has that exact storage class. SQLite may convert compatible values automatically. Other constraints and STRICT tables can impose additional restrictions.

SQLite does not have separate storage classes for Boolean or date/time values. Boolean values are commonly represented by integers 0 and 1; dates can be stored as ISO-formatted TEXT values, among other supported representations.

---

## 3. Database Setup

**Database:** day3.db  
**Database Engine:** SQLite  
**Folder:** DAY-03

### Objective

Create an empty practice database and execute the Day 03 table-design programs within it.

### Execution Steps

1. Open the SQL-CodeAndQuery repository in VS Code.
2. Open or create the DAY-03 folder.
3. Create an empty file named day3.db.
4. Press Ctrl + Shift + P and select SQLite: Open Database.
5. Select day3.db.
6. Open the required SQL program.
7. Select SQLite: Use Database and choose day3.db.
8. Select SQLite: Run Query to execute the program.

The five programs each create their own table, so no separate database_setup.sql script is required for these examples.

SQLite uses database files; CREATE DATABASE and USE are not supported SQLite statements.

---

## 4. Program 01 — Design a Student Table

**Filename:** [01_student_table.sql](01_student_table.sql)

### Objective

Design a table to store student identification, names, ages, departments and CGPA.

### Source Code

```sql
CREATE TABLE students (
    student_id INTEGER PRIMARY KEY,
    student_name TEXT,
    age INTEGER,
    department TEXT,
    cgpa REAL
);

INSERT INTO students VALUES
    (1, 'Harsha', 22, 'ECE', 8.5),
    (2, 'Rahul', 21, 'CSE', 9.2),
    (3, 'Priya', 22, 'EEE', 8.8);

SELECT * FROM students;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE students` | Creates a table named students. |
| `student_id INTEGER PRIMARY KEY` | Creates a unique integer identifier for each student. |
| `student_name TEXT` | Declares a column for names. |
| `age INTEGER` | Declares a column for whole-number ages. |
| `department TEXT` | Declares a column for department names or codes. |
| `cgpa REAL` | Declares a column suited to decimal CGPA values. |
| `INSERT INTO students VALUES` | Inserts records into the table in the declared column order. |
| First tuple | Inserts Harsha's sample student record. |
| Second tuple | Inserts Rahul's sample student record. |
| Third tuple | Inserts Priya's sample student record. |
| `SELECT * FROM students` | Retrieves all columns and rows from the table. |

### Execution Process

1. Define five columns with appropriate declared types.
2. Assign student_id as the primary key.
3. Insert three example student records.
4. Retrieve the records with SELECT.

### Expected Output

| student_id | student_name | age | department | cgpa |
|---:|---|---:|---|---:|
| 1 | Harsha | 22 | ECE | 8.5 |
| 2 | Rahul | 21 | CSE | 9.2 |
| 3 | Priya | 22 | EEE | 8.8 |

The sample values are practice data.

### Real-World Application

School and college student information systems, examination databases and academic performance tracking.

### Key Takeaway

A table's declared column types should reflect the kind of information it is intended to store.

---

## 5. Program 02 — Design an Employee Table

**Filename:** [02_employee_table.sql](02_employee_table.sql)

### Objective

Design an employee table containing identification, names, designations, salaries and joining dates.

### Source Code

```sql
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
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE employees` | Creates the employees table. |
| `employee_id INTEGER PRIMARY KEY` | Identifies every employee using a unique integer key. |
| `employee_name TEXT` | Declares a column for employee names. |
| `designation TEXT` | Declares a column for job titles. |
| `salary REAL` | Declares a column suited to fractional numerical values. |
| `joining_date TEXT` | Stores date representations as text using YYYY-MM-DD format. |
| `INSERT INTO employees VALUES` | Inserts the sample employees in table-column order. |
| Date strings | Represent the joining dates of each sample employee. |
| `SELECT * FROM employees` | Retrieves the employee records. |

### Execution Process

1. Define the employee table's schema.
2. Assign an appropriate type for each column.
3. Insert three sample employee records.
4. Retrieve the resulting records.

### Expected Output

| employee_id | employee_name | designation | salary | joining_date |
|---:|---|---|---:|---|
| 101 | Arjun | Engineer | 35000.5 | 2026-01-10 |
| 102 | Sneha | Analyst | 40000.0 | 2026-02-15 |
| 103 | Rahul | Developer | 45000.75 | 2026-03-20 |

### Important Observation

SQLite can store dates as ISO-formatted TEXT. The declared type TEXT alone does not validate whether a string is a genuine calendar date.

REAL is useful for this learning example. In systems needing exact currency arithmetic, storing amounts in the smallest currency unit as INTEGER is often preferable to floating-point values.

### Real-World Application

Employee management systems, payroll records and human resource databases.

### Key Takeaway

Proper table design considers both the kind of value and how that value will be used later.

---

## 6. Program 03 — Design a Product Inventory Table

**Filename:** [03_product_inventory.sql](03_product_inventory.sql)

### Objective

Create a product inventory table that stores product details, prices and available quantities.

### Source Code

```sql
CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT,
    category TEXT,
    price REAL,
    quantity INTEGER
);

INSERT INTO products VALUES
    (1, 'Keyboard', 'Electronics', 799.50, 20),
    (2, 'Mouse', 'Electronics', 499.99, 35),
    (3, 'Notebook', 'Stationery', 50.00, 100);

SELECT * FROM products;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE products` | Defines a table for inventory records. |
| `product_id INTEGER PRIMARY KEY` | Assigns each product a unique integer identifier. |
| `product_name TEXT` | Declares a column for product names. |
| `category TEXT` | Declares a column for product classifications. |
| `price REAL` | Declares a column suited to prices with fractional values. |
| `quantity INTEGER` | Declares a column suited to whole-number quantities. |
| `INSERT INTO products VALUES` | Inserts three sample products. |
| Values within each tuple | Correspond to product ID, name, category, price and quantity. |
| `SELECT * FROM products` | Retrieves all inventory records. |

### Execution Process

1. Determine which attributes each product needs.
2. Choose declared types for those attributes.
3. Insert three sample products.
4. Query the complete product table.

### Expected Output

| product_id | product_name | category | price | quantity |
|---:|---|---|---:|---:|
| 1 | Keyboard | Electronics | 799.5 | 20 |
| 2 | Mouse | Electronics | 499.99 | 35 |
| 3 | Notebook | Stationery | 50.0 | 100 |

### Important Observation

A product's quantity is usually a discrete count, whereas its price may include fractional amounts. For exact financial calculations, a real inventory application may store currency values as integer minor units.

### Real-World Application

Retail stores, warehouse inventory systems and electronic-component management.

### Key Takeaway

Different attributes within the same table can require different data types.

---

## 7. Program 04 — Assign Appropriate Data Types

**Filename:** [04_assign_data_types.sql](04_assign_data_types.sql)

### Objective

Design an electronic components table and inspect the declared data types of its columns.

### Source Code

```sql
CREATE TABLE electronic_components (
    component_id INTEGER PRIMARY KEY,
    component_name TEXT,
    voltage REAL,
    quantity INTEGER,
    is_available INTEGER
);

INSERT INTO electronic_components VALUES
    (1, 'LED', 2.0, 50, 1),
    (2, 'Zener Diode', 5.1, 25, 1),
    (3, 'Voltage Regulator', 12.0, 0, 0);

SELECT * FROM electronic_components;

PRAGMA table_info(electronic_components);
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE electronic_components` | Creates a table for the electronics inventory. |
| `component_id INTEGER PRIMARY KEY` | Assigns a unique identifier to each component. |
| `component_name TEXT` | Stores the component's name. |
| `voltage REAL` | Declares a column suited to voltages with decimal values. |
| `quantity INTEGER` | Declares a column suited to component counts. |
| `is_available INTEGER` | Stores a Boolean-style availability flag: 1 for available and 0 for unavailable. |
| `INSERT INTO electronic_components VALUES` | Inserts three sample electronic components. |
| `SELECT * FROM electronic_components` | Retrieves the inserted components. |
| `PRAGMA table_info(electronic_components)` | Retrieves the metadata of the specified table. |

### Execution Process

1. Identify the attributes required for an electronics inventory.
2. Select declared types according to each attribute's purpose.
3. Insert sample electronic component records.
4. Retrieve all records.
5. Inspect the schema using PRAGMA table_info().

### Expected Output — Component Records

| component_id | component_name | voltage | quantity | is_available |
|---:|---|---:|---:|---:|
| 1 | LED | 2.0 | 50 | 1 |
| 2 | Zener Diode | 5.1 | 25 | 1 |
| 3 | Voltage Regulator | 12.0 | 0 | 0 |

### Expected Output — Table Structure

| cid | name | type | notnull | dflt_value | pk |
|---:|---|---|---:|---|---:|
| 0 | component_id | INTEGER | 0 | NULL | 1 |
| 1 | component_name | TEXT | 0 | NULL | 0 |
| 2 | voltage | REAL | 0 | NULL | 0 |
| 3 | quantity | INTEGER | 0 | NULL | 0 |
| 4 | is_available | INTEGER | 0 | NULL | 0 |

### Understanding the Metadata

| Field | Meaning |
|---|---|
| cid | Zero-based position of the column in this table |
| name | Column name |
| type | Declared column type |
| notnull | Whether the metadata reports a NOT NULL constraint |
| dflt_value | Default-value expression, if present |
| pk | Position within the primary key; 0 if not part of it |

### Important Observation

SQLite commonly represents Boolean values with 0 and 1. The INTEGER declaration by itself does not restrict values to those two numbers; a CHECK constraint could enforce that rule.

PRAGMA table_info() reports the declared schema, not necessarily the storage class of every individual value.

### Real-World Application

Managing electronics laboratory components, engineering inventory and equipment availability.

### Key Takeaway

Good data-type selection connects the database structure with the real-world meaning of each attribute.

---

## 8. Program 05 — Differentiate SQLite Data Types

**Filename:** [05_sqlite_data_types.sql](05_sqlite_data_types.sql)

### Objective

Store INTEGER, REAL, TEXT and BLOB values in a table and verify their actual storage classes using typeof().

### Source Code

```sql
CREATE TABLE datatype_demo (
    integer_value INTEGER,
    real_value REAL,
    text_value TEXT,
    blob_value BLOB
);

INSERT INTO datatype_demo VALUES
    (100, 25.75, 'Hello SQLite', X'48656C6C6F');

SELECT * FROM datatype_demo;

SELECT
    typeof(integer_value) AS integer_type,
    typeof(real_value) AS real_type,
    typeof(text_value) AS text_type,
    typeof(blob_value) AS blob_type
FROM datatype_demo;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE datatype_demo` | Creates a table for demonstrating SQLite data types. |
| `integer_value INTEGER` | Declares an integer-affinity column for whole numbers. |
| `real_value REAL` | Declares a real-affinity column for floating-point numbers. |
| `text_value TEXT` | Declares a text-affinity column for character data. |
| `blob_value BLOB` | Declares a column suited to raw bytes. |
| `100` | An integer literal. |
| `25.75` | A real-number literal. |
| `'Hello SQLite'` | A text string literal. |
| `X'48656C6C6F'` | A hexadecimal BLOB literal representing five bytes. |
| `SELECT * FROM datatype_demo` | Retrieves the inserted values. |
| `typeof(integer_value)` | Returns the actual storage class of the selected integer value. |
| `typeof(real_value)` | Returns the storage class of the real value. |
| `typeof(text_value)` | Returns the storage class of the text value. |
| `typeof(blob_value)` | Returns the storage class of the binary value. |
| `AS` | Assigns a descriptive alias to each output column. |

### Execution Process

1. Create a table with four differently declared column types.
2. Insert one row containing four kinds of values.
3. Retrieve the row.
4. Inspect each stored value using typeof().
5. Compare the reported storage classes.

### Expected Output — Stored Values

| integer_value | real_value | text_value | blob_value |
|---:|---:|---|---|
| 100 | 25.75 | Hello SQLite | 48656C6C6F (hexadecimal representation) |

A SQLite client may display a BLOB as hexadecimal, raw bytes, a placeholder or another tool-specific representation.

### Expected Output — Storage Classes

| integer_type | real_type | text_type | blob_type |
|---|---|---|---|
| integer | real | text | blob |

### Understanding the BLOB Value

| Hexadecimal byte | ASCII character |
|---|---|
| 48 | H |
| 65 | e |
| 6C | l |
| 6C | l |
| 6F | o |

The BLOB contains the bytes corresponding to Hello, but it is stored as binary data rather than a TEXT string.

### Important Observation

SQLite has a fifth storage class, NULL, which is not included in this particular four-value exercise. typeof(NULL) returns the string 'null'.

The typeof() function inspects the storage class of a value. This is different from PRAGMA table_info(), which describes the columns' declared types.

### Real-World Application

Working with mixed data, sensor information, numerical measurements, text records and binary data.

### Key Takeaway

Understanding SQLite storage classes and declared types helps us design databases and verify how values are actually stored.

---

## 9. SQL Keywords and Concepts Covered

| Keyword / Concept | Purpose |
|---|---|
| CREATE TABLE | Define a new table |
| PRIMARY KEY | Uniquely identify records |
| INTEGER | Represent whole-number values and integer affinity |
| REAL | Represent floating-point values and real affinity |
| TEXT | Represent character data and text affinity |
| BLOB | Represent binary data |
| NULL | Represent an absent value |
| INSERT INTO | Insert records |
| VALUES | Specify inserted row values |
| SELECT * | Retrieve all columns |
| PRAGMA table_info() | Inspect declared column metadata |
| typeof() | Inspect a value's actual SQLite storage class |
| AS | Assign an output alias |

---

## 10. Execution Instructions

1. Open or create day3.db in DAY-03.
2. Connect each SQL file to day3.db using SQLite: Use Database.
3. Execute Programs 01–05 individually using SQLite: Run Query.
4. Use the SQLite results tab to review the output.
5. Refresh SQLite Explorer to inspect the newly created tables.

### Running an Existing Program Again

These sample programs use CREATE TABLE without IF NOT EXISTS and plain INSERT statements. They are designed for a fresh Day 03 practice database or for execution once per table. Re-running the entire program against an existing database can produce a table-already-exists or duplicate-primary-key error.

To review existing records without changing them, run just the SELECT, PRAGMA or typeof() statement. Use a new practice database for a complete repeat of the examples.

The row orders in the tables above are illustrative. Use ORDER BY when a specific output order is required. SQLite's display formatting for numbers and binary values can vary by client.

---

## 11. Programs

| No. | Program | Concepts |
|---|---|---|
| 01 | [Student Table](01_student_table.sql) | Table Design, Primary Key, INTEGER, TEXT, REAL |
| 02 | [Employee Table](02_employee_table.sql) | Employee Schema, Date Representation |
| 03 | [Product Inventory](03_product_inventory.sql) | Inventory Design, Numeric Types |
| 04 | [Assign Data Types](04_assign_data_types.sql) | Electronics Inventory, Boolean Representation, Schema Inspection |
| 05 | [SQLite Data Types](05_sqlite_data_types.sql) | Storage Classes, BLOB, typeof() |

---

## 12. Tools and Technologies

- SQL
- SQLite
- Visual Studio Code
- SQLite Extension
- Git
- GitHub

---

## 13. Daily Learning Summary

Day 03 focuses on designing relational tables and choosing appropriate data types based on the meaning of real-world information. The exercises cover student records, employee records, inventory management and the storage classes supported by SQLite.

These concepts establish the foundation for creating tables reliably and understanding more advanced constraints and data manipulation operations.

## 14. Coming Up Next

**Day 04 — CREATE TABLE**

Creating structured tables and understanding table-definition syntax in greater detail.

---

**Code & Query — 30 Days of Python × SQL**

**Learn · Implement · Share**

#CodeAndQuery30
