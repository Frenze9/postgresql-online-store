-- Products and categories they belong to
SELECT
    p.id,
    p.product_name,
    p.price,
    c.category_name
FROM products p
INNER JOIN categories c
    ON p.category_id = c.id
ORDER BY c.category_name, p.product_name;

-- All customers and their orders
SELECT
    c.id AS customer_id,
    c.first_name,
    c.last_name,
    o.id AS order_id,
    o.status
FROM customers c
LEFT JOIN orders o
    ON c.id = o.customer_id
ORDER BY c.id;

-- Customers without orders
SELECT
    c.id,
    c.first_name,
    c.last_name,
    c.email
FROM customers c
LEFT JOIN orders o
    ON c.id = o.customer_id
WHERE o.id IS NULL;

-- Detailed order information
SELECT
    o.id AS order_id,
    c.first_name,
    c.last_name,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    oi.quantity * oi.unit_price AS item_total
FROM orders o
JOIN customers c
    ON o.customer_id = c.id
JOIN order_items oi
    ON o.id = oi.order_id
JOIN products p
    ON oi.product_id = p.id
ORDER BY o.id;

-- Display all categories and amount of products
SELECT
    c.category_name,
    COUNT(p.id) AS total_products
FROM categories c
LEFT JOIN products p
    ON c.id = p.category_id
GROUP BY c.id, c.category_name
ORDER BY total_products DESC;
