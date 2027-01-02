SELECT
    product_name,
    price,
    ROUND(price * 0.10, 2) AS discount_amount,
    ROUND(price * 0.90, 2) AS discounted_price
FROM products
ORDER BY product_id;