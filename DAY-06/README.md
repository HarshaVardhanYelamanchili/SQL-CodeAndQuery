# CODE & QUERY | Day 06/30 — SQL SELECT (SQLite)

## Overview

Day 6 focuses on retrieving rows and columns from an existing table, giving output columns readable names and using arithmetic expressions to calculate useful information.

## Concepts

- SELECT, FROM and the wildcard *
- Selecting specific columns
- Column aliases (AS)
- Arithmetic expressions in SELECT
- ROUND() and calculated columns
- ORDER BY for consistent output

## Program list

| No. | Filename | Task |
| --- | --- | --- |
| 00 | `00_database_setup.sql` | Create and populate a Day 6 practice table |
| 01 | `01_retrieve_all_columns.sql` | Retrieve All Columns |
| 02 | `02_retrieve_specific_columns.sql` | Retrieve Specific Columns |
| 03 | `03_column_aliases.sql` | Use Column Aliases |
| 04 | `04_arithmetic_calculations.sql` | Arithmetic Calculations in a Query |
| 05 | `05_total_product_value.sql` | Calculate Total Product Value |

## 00 — Database setup

Create a new SQLite database file named day6.db inside DAY-06 and open it in your VS Code SQLite extension. Execute the setup script against it once before running the queries.

You can also use your Day 5 database if it contains the same products table and sample data, but a separate database keeps each lesson independent.

```sql
-- Create and populate the Day 6 practice table.
CREATE TABLE IF NOT EXISTS products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT,
    price REAL NOT NULL CHECK (price >= 0),
    quantity INTEGER DEFAULT 0 CHECK (quantity >= 0)
);

INSERT INTO products (product_id, product_name, category, price, quantity)
VALUES
    (1, 'Keyboard', 'Electronics', 799.50, 20),
    (2, 'Mouse', 'Electronics', 499.99, 35),
    (3, 'Notebook', 'Stationery', 50.00, 100),
    (4, 'Monitor', 'Electronics', 8500.00, 10)
ON CONFLICT(product_id) DO NOTHING;
```

CREATE TABLE IF NOT EXISTS creates the products table if needed, and INSERT adds the four example products from Day 5. The targeted ON CONFLICT clause makes repeated setup safe for duplicate product IDs. It does not overwrite existing values or suppress unrelated errors.

## SELECT syntax

```sql
SELECT column1, column2
FROM table_name;
```

SELECT retrieves information; it does not modify table records. FROM identifies the data source.

## 01 — Retrieve All Columns

```sql
SELECT * FROM products
ORDER BY product_id;
```

### Explanation

SELECT retrieves data. The asterisk means every column. FROM identifies the table, and ORDER BY product_id makes the displayed row order predictable.

### Expected output

| product_id | product_name | category | price | quantity |
| --- | --- | --- | --- | --- |
| 1 | Keyboard | Electronics | 799.50 | 20 |
| 2 | Mouse | Electronics | 499.99 | 35 |
| 3 | Notebook | Stationery | 50.00 | 100 |
| 4 | Monitor | Electronics | 8500.00 | 10 |

## 02 — Retrieve Specific Columns

```sql
SELECT product_name, price
FROM products
ORDER BY product_id;
```

### Explanation

List only the column names you need, separated by commas. The result returns two columns without changing the source table.

### Expected output

| product_name | price |
| --- | --- |
| Keyboard | 799.50 |
| Mouse | 499.99 |
| Notebook | 50.00 |
| Monitor | 8500.00 |

## 03 — Use Column Aliases

```sql
SELECT product_name AS "Product Name",
       price AS "Unit Price",
       quantity AS "Stock Quantity"
FROM products
ORDER BY product_id;
```

### Explanation

AS gives a temporary heading to a selected column. Double quotes permit aliases containing spaces. The original table and column names are unchanged. These are column aliases, not table aliases.

### Expected output

| Product Name | Unit Price | Stock Quantity |
| --- | --- | --- |
| Keyboard | 799.50 | 20 |
| Mouse | 499.99 | 35 |
| Notebook | 50.00 | 100 |
| Monitor | 8500.00 | 10 |

## 04 — Arithmetic Calculations in a Query

```sql
SELECT product_name,
       price,
       ROUND(price * 0.10, 2) AS discount_amount,
       ROUND(price * 0.90, 2) AS discounted_price
FROM products
ORDER BY product_id;
```

### Explanation

SELECT can evaluate arithmetic expressions for each row. Here 10% of price is calculated using multiplication by 0.10, and the price after the illustrative 10% discount is 90% of the original. ROUND(value, 2) rounds the result to two decimal places; it does not force a display of trailing zeros. The original stored prices are unchanged.

### Expected output

| product_name | price | discount_amount | discounted_price |
| --- | --- | --- | --- |
| Keyboard | 799.50 | 79.95 | 719.55 |
| Mouse | 499.99 | 50.00 | 449.99 |
| Notebook | 50.00 | 5.00 | 45.00 |
| Monitor | 8500.00 | 850.00 | 7650.00 |

## 05 — Calculate Total Product Value

```sql
SELECT product_id,
       product_name,
       price,
       quantity,
       ROUND(price * quantity, 2) AS total_value
FROM products
ORDER BY product_id;
```

### Explanation

Multiplication of unit price by available quantity gives each product's inventory value. ROUND limits the displayed numeric result to two decimal places of precision, and AS names the calculated column total_value. This is the value per product, not the total across the entire inventory.

### Expected output

| product_id | product_name | price | quantity | total_value |
| --- | --- | --- | --- | --- |
| 1 | Keyboard | 799.50 | 20 | 15990.00 |
| 2 | Mouse | 499.99 | 35 | 17499.65 |
| 3 | Notebook | 50.00 | 100 | 5000.00 |
| 4 | Monitor | 8500.00 | 10 | 85000.00 |


## How to execute in VS Code

1. Open the SQL repository and DAY-06 folder.
2. Create a new SQLite database file named day6.db and open it in SQLite Explorer.
3. Open 00_database_setup.sql. Select the entire script and choose Run Query against day6.db.
4. Refresh SQLite Explorer and confirm the products table exists.
5. Open the numbered SELECT programs and execute each against that same database.

The five SELECT programs are independent of one another once setup is complete. You may run them repeatedly because they do not change the database.

## Common mistakes

| Problem | Explanation / solution |
| --- | --- |
| no such table: products | Verify the active database and run the setup script first |
| no such column | Check column spelling with PRAGMA table_info(products) |
| UNIQUE constraint failed | Use the supplied setup; it handles existing product IDs |
| Incorrect alias syntax | Use AS plus a valid alias; double-quote aliases containing spaces |
| Output differs | Earlier database records may have different values; use a fresh day6.db |

The expected tables use two decimal places for readability. SQLite clients may show fewer trailing zeros. Prices and discounts are fictional examples for learning; real financial systems often store currency in integer minor units for precision.

## Learning outcomes

I can retrieve all or selected columns, rename result columns, calculate derived values, and understand how SELECT queries support inventory analysis.

---
Part of my 30-day multidisciplinary learning journey — **CODE & QUERY**.
