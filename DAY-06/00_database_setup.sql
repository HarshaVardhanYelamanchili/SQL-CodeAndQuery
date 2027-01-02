CREATE TABLE IF NOT EXISTS products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT,
    price REAL NOT NULL CHECK (price >= 0),
    quantity INTEGER DEFAULT 0 CHECK (quantity >= 0)
);

INSERT INTO products (
    product_id, product_name, category, price, quantity
)
VALUES
    (1, 'Keyboard', 'Electronics', 799.50, 20),
    (2, 'Mouse', 'Electronics', 499.99, 35),
    (3, 'Notebook', 'Stationery', 50.00, 100),
    (4, 'Monitor', 'Electronics', 8500.00, 10)
ON CONFLICT(product_id) DO NOTHING;