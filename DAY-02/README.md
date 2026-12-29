# Day 02 — SQL Command Categories

## Code & Query | 30 Days of Python × SQL

**Track:** SQL  
**Day:** 02/30  
**Author:** Harsha Vardhan Yelamanchili  
**Database Engine:** SQLite  

---

## 1. Learning Objectives

- Understand the categories of SQL commands.
- Create and inspect database tables using DDL.
- Insert, update and delete records using DML.
- Retrieve and filter information using DQL.
- Understand access control and transaction management.
- Classify SQL statements in a sample database workflow.
- Recognize the differences between SQLite and server-based databases.

---

## 2. Introduction to SQL Command Categories

| Category | Full Form | Purpose | Common Examples |
|---|---|---|---|
| DDL | Data Definition Language | Define or modify database structures | CREATE, ALTER, DROP |
| DML | Data Manipulation Language | Insert, modify or remove stored data | INSERT, UPDATE, DELETE |
| DQL | Data Query Language | Retrieve information | SELECT |
| DCL | Data Control Language | Manage database access and permissions | GRANT, REVOKE |
| TCL | Transaction Control Language | Manage transactions | BEGIN, COMMIT, ROLLBACK |

DQL is commonly taught as a separate category, although some classifications include SELECT under DML.

SQLite does not implement GRANT or REVOKE. It is an embedded, file-based database engine rather than a server with a built-in user privilege system.

---

## 3. Database Setup

**Filename:** [database_setup.sql](database_setup.sql)  
**Database:** college.db

### Objective

Create a students table containing sample college records.

### Source Code

```sql
CREATE TABLE IF NOT EXISTS students (
    id INTEGER PRIMARY KEY,
    name TEXT,
    age INTEGER,
    department TEXT
);

INSERT OR IGNORE INTO students
    (id, name, age, department)
VALUES
    (1, 'Harsha', 22, 'ECE'),
    (2, 'Rahul', 21, 'CSE'),
    (3, 'Priya', 22, 'EEE'),
    (4, 'Arjun', 23, 'MECH'),
    (5, 'Sneha', 21, 'ECE');

SELECT * FROM students;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE IF NOT EXISTS students` | Creates the students table if it is absent. |
| `id INTEGER PRIMARY KEY` | Declares a unique integer student identifier. |
| `name TEXT` | Declares a text column for names. |
| `age INTEGER` | Declares an integer column for age. |
| `department TEXT` | Declares a text column for department. |
| `INSERT OR IGNORE INTO students` | Inserts sample records and skips applicable constraint conflicts such as duplicate IDs. |
| `(id, name, age, department)` | Specifies the target columns and their order. |
| `VALUES` | Supplies the values for the new records. |
| `SELECT * FROM students` | Retrieves all rows and columns from the table. |

### Expected Output

| id | name | age | department |
|---:|---|---:|---|
| 1 | Harsha | 22 | ECE |
| 2 | Rahul | 21 | CSE |
| 3 | Priya | 22 | EEE |
| 4 | Arjun | 23 | MECH |
| 5 | Sneha | 21 | ECE |

SQLite uses a database file, so MySQL statements such as CREATE DATABASE and USE are not needed or supported.

---

## 4. Program 01 — Data Definition Language (DDL)

**Filename:** [01_ddl_commands.sql](01_ddl_commands.sql)

### Objective

Create a courses table and inspect its structure.

### Source Code

```sql
-- CREATE: Create a new table
CREATE TABLE IF NOT EXISTS courses (
    course_id INTEGER PRIMARY KEY,
    course_name TEXT,
    duration INTEGER
);

PRAGMA table_info(courses);
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `CREATE TABLE` | Defines a new database table. |
| `IF NOT EXISTS` | Prevents an error if the table already exists. |
| `courses` | Names the new table. |
| `course_id INTEGER PRIMARY KEY` | Declares each course's unique integer identifier. |
| `course_name TEXT` | Stores the course name. |
| `duration INTEGER` | Stores the course duration as an integer. |
| `PRAGMA table_info(courses)` | Displays metadata about the columns in the courses table. |

### Execution Process

1. Check whether the courses table already exists.
2. If not, create its three columns and primary key.
3. Retrieve metadata describing the resulting table.

### Expected Output

| cid | name | type | notnull | dflt_value | pk |
|---:|---|---|---:|---|---:|
| 0 | course_id | INTEGER | 0 | NULL | 1 |
| 1 | course_name | TEXT | 0 | NULL | 0 |
| 2 | duration | INTEGER | 0 | NULL | 0 |

The SQLite-specific PRAGMA reports metadata; it is not itself the DDL statement demonstrated here.

### Real-World Application

Designing course catalogs, employee records and inventory tables.

### Key Takeaway

DDL defines the structure of a database rather than inserting or retrieving individual records.

---

## 5. Program 02 — Data Manipulation Language (DML)

**Filename:** [02_dml_commands.sql](02_dml_commands.sql)

### Objective

Demonstrate INSERT, UPDATE and DELETE using course records.

### Prerequisite

Run Program 01 to create the courses table.

### Source Code

```sql
-- INSERT: Add course records
INSERT INTO courses VALUES
    (101, 'Python', 30),
    (102, 'SQL', 30),
    (103, 'Java', 45);

-- UPDATE: Modify a course duration
UPDATE courses
SET duration = 40
WHERE course_id = 101;

-- DELETE: Remove a selected course
DELETE FROM courses
WHERE course_id = 103;

SELECT * FROM courses ORDER BY course_id;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `INSERT INTO courses` | Adds sample courses to the table. |
| `VALUES` | Supplies the course IDs, names and durations. |
| `UPDATE courses` | Identifies the table whose data will be modified. |
| `SET duration = 40` | Changes the selected course's duration to 40. |
| `WHERE course_id = 101` | Limits the update to the Python course. |
| `DELETE FROM courses` | Removes rows from the courses table. |
| `WHERE course_id = 103` | Limits deletion to the temporary Java example. |
| `SELECT * FROM courses ORDER BY course_id` | Displays the final records in course ID order. |

### Execution Process

1. Insert three sample courses.
2. Update the duration of course 101.
3. Delete only course 103.
4. Retrieve the remaining two courses.

### Expected Output

| course_id | course_name | duration |
|---:|---|---:|
| 101 | Python | 40 |
| 102 | SQL | 30 |

### Important Observation

An UPDATE or DELETE statement without a WHERE clause may affect every row in the table. The INSERT example assumes the course IDs do not already exist; running it again on the same database can cause a duplicate-primary-key error. Use a fresh practice database or skip the INSERT when the records already exist.

### Real-World Application

Adding students to a course catalog, updating course duration and removing obsolete records.

### Key Takeaway

DML modifies the data stored inside tables.

---

## 6. Program 03 — Data Query Language (DQL)

**Filename:** [03_dql_commands.sql](03_dql_commands.sql)

### Objective

Retrieve all course records, a single column and records matching a condition.

### Prerequisite

Run Programs 01 and 02 before executing the queries.

### Source Code

```sql
-- Retrieve all columns and rows
SELECT * FROM courses;

-- Retrieve a single column
SELECT course_name FROM courses;

-- Filter the result
SELECT *
FROM courses
WHERE duration > 30;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `SELECT *` | Retrieves every column. |
| `FROM courses` | Identifies the source table. |
| `SELECT course_name` | Retrieves only the course name column. |
| `WHERE duration > 30` | Filters the result to courses with a duration greater than 30. |

### Execution Process

1. Retrieve the entire table.
2. Retrieve only the course name.
3. Apply a condition to return matching course records.

### Expected Output — All Records

| course_id | course_name | duration |
|---:|---|---:|
| 101 | Python | 40 |
| 102 | SQL | 30 |

### Expected Output — Single Column

| course_name |
|---|
| Python |
| SQL |

### Expected Output — Filtered Records

| course_id | course_name | duration |
|---:|---|---:|
| 101 | Python | 40 |

### Real-World Application

Searching course catalogs and retrieving only the information needed for reports.

### Key Takeaway

DQL retrieves information without modifying the stored records.

---

## 7. Program 04 — DCL and TCL Concepts

**Filename:** [04_dcl_tcl_commands.sql](04_dcl_tcl_commands.sql)

### Objective

Understand access restrictions conceptually and demonstrate transaction rollback in SQLite.

### Prerequisite

Run Programs 01 and 02 first. The Python course should have a duration of 40 and the SQL course a duration of 30.

### Part A — DCL Concept in SQLite

SQLite does not support server-style GRANT and REVOKE statements. The following example uses SQLite's connection-level query_only setting to demonstrate read-only behavior. It is not a true DCL permission system.

```sql
PRAGMA query_only = ON;

SELECT * FROM courses;

PRAGMA query_only = OFF;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `PRAGMA query_only = ON` | Prevents ordinary database writes through the current connection. |
| `SELECT * FROM courses` | Reads the course records while query-only mode is enabled. |
| `PRAGMA query_only = OFF` | Allows ordinary writes again where the connection otherwise has access. |

### Expected Output — Read-Only Query

| course_id | course_name | duration |
|---:|---|---:|
| 101 | Python | 40 |
| 102 | SQL | 30 |

### Part B — Transaction Control Language

```sql
BEGIN TRANSACTION;

UPDATE courses
SET duration = 60
WHERE course_id = 101;

SELECT * FROM courses;

ROLLBACK;

SELECT * FROM courses;
```

### Code Explanation

| Statement | Explanation |
|---|---|
| `BEGIN TRANSACTION` | Starts a transaction. |
| `UPDATE courses` | Modifies a course record within the transaction. |
| `SET duration = 60` | Sets the Python course duration to 60 temporarily. |
| `WHERE course_id = 101` | Targets only course 101. |
| First SELECT | Displays the updated value before rollback. |
| `ROLLBACK` | Cancels uncommitted changes made within the transaction. |
| Final SELECT | Verifies that the original value has been restored. |

### Expected Output — Before Rollback

| course_id | course_name | duration |
|---:|---|---:|
| 101 | Python | 60 |
| 102 | SQL | 30 |

### Expected Output — After Rollback

| course_id | course_name | duration |
|---:|---|---:|
| 101 | Python | 40 |
| 102 | SQL | 30 |

### Transaction Commands

| Command | Purpose |
|---|---|
| BEGIN TRANSACTION | Start a transaction |
| COMMIT | Make changes in the transaction permanent |
| ROLLBACK | Cancel uncommitted changes in the transaction |

Execute the transaction block in one run on the same connection. Replacing ROLLBACK with COMMIT would preserve the updated value of 60 instead.

### Real-World Application

Transactions are useful for banking, reservations and inventory operations that require consistent and recoverable updates.

### Key Takeaway

DCL concerns access permissions, whereas TCL manages the reliability of related database changes. SQLite supports TCL and offers connection-level settings, but not a server-style DCL privilege system.

---

## 8. Program 05 — Sample Database Workflow

**Filename:** [05_database_workflow.sql](05_database_workflow.sql)

### Objective

Classify statements used in a complete example that creates, populates, updates and queries an employees table.

### Source Code

```sql
-- DDL: Define the table
CREATE TABLE IF NOT EXISTS employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT,
    salary INTEGER
);

-- DML: Insert records
INSERT INTO employees VALUES
    (1, 'Harsha', 30000),
    (2, 'Rahul', 25000);

-- DQL: View initial records
SELECT * FROM employees;

-- TCL: Begin a transaction
BEGIN TRANSACTION;

-- DML: Update a salary
UPDATE employees
SET salary = 35000
WHERE employee_id = 1;

-- TCL: Save the transaction
COMMIT;

-- DQL: Retrieve employee records
SELECT * FROM employees ORDER BY employee_id;
```

### Code Explanation

| Statement | Category | Explanation |
|---|---|---|
| CREATE TABLE | DDL | Defines the employees table. |
| employee_id INTEGER PRIMARY KEY | DDL | Defines a unique integer employee identifier. |
| employee_name TEXT | DDL | Declares the name column. |
| salary INTEGER | DDL | Declares a numeric salary column. |
| INSERT INTO | DML | Adds sample employee records. |
| BEGIN TRANSACTION | TCL | Starts a transaction. |
| UPDATE | DML | Changes an existing record. |
| SET salary = 35000 | DML | Assigns the updated salary. |
| WHERE employee_id = 1 | DML clause | Restricts the update to the selected employee. |
| COMMIT | TCL | Saves the transaction's changes. |
| SELECT | DQL | Retrieves the final records. |

### Execution Process

1. Create the employees table.
2. Insert sample employee records.
3. Retrieve the initial records.
4. Start a transaction.
5. Update the salary for employee 1.
6. Commit the update.
7. Retrieve the final employee records.

### Expected Output — Before Update

| employee_id | employee_name | salary |
|---:|---|---:|
| 1 | Harsha | 30000 |
| 2 | Rahul | 25000 |

### Expected Output — After Commit

| employee_id | employee_name | salary |
|---:|---|---:|
| 1 | Harsha | 35000 |
| 2 | Rahul | 25000 |

The INSERT example assumes the employee IDs do not already exist. To run the complete workflow again, use a fresh practice database or skip the INSERT if the records are already present.

### Real-World Application

An employee management system uses similar categories to define its schema, create employee records, update salaries and generate reports.

### Key Takeaway

Different SQL command categories work together to support a complete database workflow.

---

## 9. SQL Keywords and Concepts Covered

| Keyword / Concept | Purpose |
|---|---|
| CREATE TABLE | Create a database table |
| IF NOT EXISTS | Avoid recreating an existing table |
| PRIMARY KEY | Uniquely identify records |
| INSERT INTO | Add rows |
| UPDATE | Modify existing rows |
| SET | Assign an updated column value |
| DELETE FROM | Remove rows |
| SELECT | Retrieve information |
| WHERE | Apply a condition |
| ORDER BY | Sort returned rows |
| PRAGMA table_info | Inspect SQLite column metadata |
| PRAGMA query_only | Control ordinary writes on a SQLite connection |
| BEGIN TRANSACTION | Start a transaction |
| COMMIT | Save changes made in a transaction |
| ROLLBACK | Cancel uncommitted transaction changes |

---

## 10. Execution Instructions

### Requirements

- SQLite database file
- Visual Studio Code
- SQLite extension for VS Code

### Steps

1. Create or open a database named college.db in DAY-02.
2. Open database_setup.sql and connect it to college.db.
3. Execute the setup script.
4. Run Programs 01 and 02 to prepare the courses table and required records.
5. Run Program 03 to retrieve course information.
6. Run Program 04 on the same connection to demonstrate transactions.
7. Run Program 05 to create and query the employee example.
8. Compare the results with the expected outputs.

Use `SQLite: Use Database` to connect each SQL file and `SQLite: Run Query` to execute it. The generated .db file can be recreated locally and is excluded from version control by the root .gitignore.

The example outputs assume the described starting data. Row ordering is not guaranteed without ORDER BY.

---

## 11. Programs

| No. | Program | Concepts |
|---|---|---|
| 01 | [DDL Commands](01_ddl_commands.sql) | CREATE TABLE, PRAGMA |
| 02 | [DML Commands](02_dml_commands.sql) | INSERT, UPDATE, DELETE |
| 03 | [DQL Commands](03_dql_commands.sql) | SELECT, WHERE |
| 04 | [DCL and TCL Concepts](04_dcl_tcl_commands.sql) | Read-only concept, Transactions |
| 05 | [Database Workflow](05_database_workflow.sql) | DDL, DML, DQL, TCL |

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

Day 02 introduces the main categories of SQL commands and demonstrates how they define database structures, manipulate data, retrieve results and manage transactions.

SQLite-compatible programs highlight the distinction between SQLite's embedded database model and server-based database privilege systems.

## 14. Coming Up Next

**Day 03 — Tables and SQL Data Types**

---

**Code & Query — 30 Days of Python × SQL**

**Learn · Implement · Share**

#CodeAndQuery30
