SELECT
    product_id,
    product_name,
    price,
    quantity,
    ROUND(price * quantity, 2) AS total_value
FROM products
ORDER BY product_id;