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