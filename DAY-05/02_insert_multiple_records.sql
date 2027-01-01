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
    (4, 'Monitor', 'Electronics', 8500, 10);

SELECT * FROM products;