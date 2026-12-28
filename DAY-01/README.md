
# Day 01 — Database Fundamentals

## Code & Query | 30 Days of Python × SQL

**Track:** SQL  
**Day:** 01/30  
**Author:** Harsha Vardhan Yelamanchili  
**Database Engine:** SQLite  

---

## 1. Learning Objectives

- Understand databases, DBMS and RDBMS.
- Understand tables, rows and columns.
- Explore the structure of a database.
- Retrieve records using SELECT.
- Understand SQL aliases and constant values.
- Explore real-world database applications.

---

## 2. Database Setup

**Filename:** [database_setup.sql](database_setup.sql)

### Objective

Create a table named `students` and populate it with sample records for executing the SQL programs.

### Source Code

```sql
CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY,
    name TEXT,
    age INTEGER,
    marks REAL
);

INSERT OR IGNORE INTO students
VALUES
    (1, 'Harsha', 22, 85),
    (2, 'Arjun', 21, 92),
    (3, 'Ravi', 22, 78),
    (4, 'Priya', 20, 95),
    (5, 'Sneha', 21, 88);
```

### Code Explanation

| Statement | Explanation |
|---|---|
| CREATE TABLE | Creates a new table in the database. |
| IF NOT EXISTS | Creates the table only if it does not already exist. |
| students | Specifies the table name. |
| id INTEGER PRIMARY KEY | Stores a unique integer identifier for every student. |
| name TEXT | Stores the student's name. |
| age INTEGER | Stores the student's age as a whole number. |
| marks REAL | Stores numerical marks, including decimal values. |
| INSERT | Adds records to a table. |
| OR IGNORE | Skips records that violate applicable constraints, such as duplicate primary keys. |
| INTO students | Specifies the destination table. |
| VALUES | Specifies the records to insert. |
| Semicolon (;) | Indicates the end of an SQL statement. |

### Sample Database

**Table Name:** students

| ID | Name | Age | Marks |
|---:|---|---:|---:|
| 1 | Harsha | 22 | 85 |
| 2 | Arjun | 21 | 92 |
| 3 | Ravi | 22 | 78 |
| 4 | Priya | 20 | 95 |
| 5 | Sneha | 21 | 88 |

---

## 3. Program 01 — Identify Database Structure

**Filename:** [01_database_structure.sql](01_database_structure.sql)

### Objective

Identify the tables present in a database and examine the structure of the students table.

### Source Code

```sql
SELECT name
FROM sqlite_master
WHERE type = 'table';

PRAGMA table_info(students);
```

### Code Explanation

| Statement | Explanation |
|---|---|
| SELECT name | Retrieves the name column. |
| FROM sqlite_master | Accesses SQLite's internal schema table containing information about database objects. |
| WHERE | Filters records based on a specified condition. |
| type = 'table' | Retrieves only objects classified as tables. |
| PRAGMA | Executes an SQLite-specific instruction. |
| table_info(students) | Displays information about the columns of the students table. |

### Expected Output — Table Names

| name |
|---|
| students |

### Expected Output — Table Structure

| cid | name | type | notnull | dflt_value | pk |
|---:|---|---|---:|---|---:|
| 0 | id | INTEGER | 0 | NULL | 1 |
| 1 | name | TEXT | 0 | NULL | 0 |
| 2 | age | INTEGER | 0 | NULL | 0 |
| 3 | marks | REAL | 0 | NULL | 0 |

### Understanding the Output

- **cid:** Column position.
- **name:** Column name.
- **type:** Declared data type.
- **notnull:** Indicates an explicitly declared NOT NULL constraint.
- **dflt_value:** Default column value.
- **pk:** Indicates whether the column is part of the primary key.

### Key Takeaway

A database contains structured objects, and SQLite provides commands to examine their structure.

---

## 4. Program 02 — Retrieve All Records

**Filename:** [02_select_all.sql](02_select_all.sql)

### Objective

Retrieve all rows and columns from the students table.

### Source Code

```sql
SELECT *
FROM students;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| SELECT | Retrieves data from a database. |
| * | Wildcard representing all columns. |
| FROM | Specifies the source table. |
| students | Name of the table from which data is retrieved. |

### Execution Process

1. Identify the students table.
2. Select all columns using the wildcard.
3. Retrieve every row because no filtering condition is specified.
4. Display the result.

### Expected Output

| id | name | age | marks |
|---:|---|---:|---:|
| 1 | Harsha | 22 | 85.0 |
| 2 | Arjun | 21 | 92.0 |
| 3 | Ravi | 22 | 78.0 |
| 4 | Priya | 20 | 95.0 |
| 5 | Sneha | 21 | 88.0 |

### Real-World Application

Retrieving all employee details from an employee database.

### Key Takeaway

SELECT * retrieves every column from the specified table.

---

## 5. Program 03 — Retrieve a Single Column

**Filename:** [03_select_column.sql](03_select_column.sql)

### Objective

Retrieve only the names of students instead of displaying all available information.

### Source Code

```sql
SELECT name
FROM students;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| SELECT | Retrieves the requested data. |
| name | Specifies the column to retrieve. |
| FROM | Identifies the source table. |
| students | Name of the source table. |

### Execution Process

1. Identify the students table.
2. Locate the name column.
3. Retrieve the name value from each record.
4. Display only the selected column.

### Expected Output

| name |
|---|
| Harsha |
| Arjun |
| Ravi |
| Priya |
| Sneha |

### Real-World Application

Retrieving customer email addresses from a customer database without displaying unrelated information.

### Key Takeaway

Specifying individual column names allows us to retrieve only the information required.

---

## 6. Program 04 — Display a Constant Value

**Filename:** [04_select_constant.sql](04_select_constant.sql)

### Objective

Display a constant text value using SQL without retrieving data from a table.

### Source Code

```sql
SELECT 'Hello, SQL!' AS message;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| SELECT | Returns the specified value. |
| 'Hello, SQL!' | A string literal representing constant text. |
| AS | Assigns an alias to the output column. |
| message | Temporary name assigned to the output column. |

### Execution Process

1. Evaluate the constant text value.
2. Assign the column alias message.
3. Display the result.

### Expected Output

| message |
|---|
| Hello, SQL! |

### Important Observation

This query does not require a FROM clause because it retrieves a constant value rather than information stored in a table.

### Real-World Application

Displaying predefined messages, values or calculated expressions in query results.

### Key Takeaway

SELECT can return constants and expressions without accessing a table.

---

## 7. Program 05 — Database Applications

**Filename:** [05_database_applications.sql](05_database_applications.sql)

### Objective

Identify common real-world applications of databases and combine multiple query results.

### Source Code

```sql
SELECT 'Banking' AS application
UNION ALL
SELECT 'Healthcare'
UNION ALL
SELECT 'Education'
UNION ALL
SELECT 'E-Commerce'
UNION ALL
SELECT 'Railway Reservations';
```

### Code Explanation

| Statement | Explanation |
|---|---|
| SELECT 'Banking' | Returns Banking as a constant text value. |
| AS application | Assigns a meaningful name to the output column. |
| UNION ALL | Combines the rows returned by multiple SELECT statements without eliminating duplicates. |
| SELECT 'Healthcare' | Returns another constant value. |
| Remaining SELECT statements | Return additional database application areas. |

### Execution Process

1. Each SELECT statement returns one row.
2. UNION ALL combines the individual results.
3. All returned rows are retained.
4. The combined result is displayed under the application column.

### Expected Output

| application |
|---|
| Banking |
| Healthcare |
| Education |
| E-Commerce |
| Railway Reservations |

### Real-World Applications

| Industry | Database Usage |
|---|---|
| Banking | Customer accounts and transactions |
| Healthcare | Patient records and appointments |
| Education | Student records and examination results |
| E-Commerce | Products, customers and orders |
| Railway Reservations | Passenger information and ticket bookings |

### Key Takeaway

Database systems are used across industries to organize, retrieve and manage information.

---

## 8. SQL Keywords and Concepts Covered

| Keyword | Purpose |
|---|---|
| CREATE TABLE | Create a table |
| INSERT INTO | Insert records |
| SELECT | Retrieve data |
| FROM | Specify the source table |
| WHERE | Filter records |
| AS | Assign an alias |
| UNION ALL | Combine query results |
| PRIMARY KEY | Uniquely identify records |
| PRAGMA | Execute SQLite-specific instructions |

---

## 9. Execution Instructions

1. Create or open a SQLite database named students.db.
2. Execute database_setup.sql.
3. Open the required SQL program in VS Code.
4. Connect the SQL file to students.db.
5. Execute the query.
6. Compare the results with the expected output.

Note: Displayed row order may vary unless ORDER BY is used.

---

## 10. Tools and Technologies

- SQL
- SQLite
- Visual Studio Code
- SQLite VS Code Extension
- Git
- GitHub

---

## 11. Daily Learning Summary

Day 01 focuses on understanding database fundamentals, creating a sample table, retrieving records and exploring basic SQL statements.

These concepts establish the foundation for working with relational databases and understanding more advanced SQL operations.

## 12. Coming Up Next

**Day 02 — SQL Command Categories**

DDL, DML, DQL, DCL and TCL.

---

**Code & Query — 30 Days of Python × SQL**

**Learn · Implement · Share**

#CodeAndQuery30
