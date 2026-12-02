-- Top 5 most expensive products
SELECT product_name, price, stock
FROM products
ORDER BY price DESC
LIMIT 5;

-- Products with low stock
SELECT product_name, stock
FROM products
WHERE stock < 10
ORDER BY stock ASC;

-- Average product price
SELECT ROUND(AVG(price), 2) AS average_price
FROM products;

-- Products per category
SELECT
    c.category_name,
    COUNT(p.id) AS total_products
FROM categories c
LEFT JOIN products p
    ON c.id = p.category_id
GROUP BY c.id, c.category_name
ORDER BY total_products DESC;

-- Total value of each order
SELECT
    o.id AS order_id,
    c.first_name,
    c.last_name,
    SUM(oi.quantity * oi.unit_price) AS total_amount
FROM orders o
JOIN customers c
    ON o.customer_id = c.id
JOIN order_items oi
    ON o.id = oi.order_id
GROUP BY o.id, c.first_name, c.last_name
ORDER BY total_amount DESC;

-- Revenue per customer
SELECT
    c.id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.id) AS total_orders,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM customers c
JOIN orders o
    ON c.id = o.customer_id
JOIN order_items oi
    ON o.id = oi.order_id
GROUP BY c.id, c.first_name, c.last_name
ORDER BY total_spent DESC;
