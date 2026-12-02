-- Find products that are more expensive than the average product price
SELECT
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
)
ORDER BY price DESC;

-- Find customers who have placed at least one order
SELECT
    id,
    first_name,
    last_name
FROM customers
WHERE id IN (
    SELECT customer_id
    FROM orders
)
ORDER BY id;

-- Find customers who have never placed an order
SELECT
    id,
    first_name,
    last_name
FROM customers c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders o
    WHERE o.customer_id = c.id
)
ORDER BY id;

-- Find products that have never been ordered
SELECT
    p.id,
    p.product_name,
    p.price
FROM products p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items oi
    WHERE oi.product_id = p.id
)
ORDER BY p.product_name;


-- Find orders whose total value is higher than the average order value
SELECT
    order_totals.order_id,
    order_totals.order_total
FROM (
    SELECT
        o.id AS order_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.id = oi.order_id
    GROUP BY o.id
) AS order_totals
WHERE order_totals.order_total > (
    SELECT AVG(order_total)
    FROM (
        SELECT
            SUM(oi.quantity * oi.unit_price) AS order_total
        FROM orders o
        JOIN order_items oi
            ON o.id = oi.order_id
        GROUP BY o.id
    ) AS average_order_totals
)
ORDER BY order_totals.order_total DESC;


-- Find products that are more expensive than at least one product in the Accessories category
SELECT
    product_name,
    price
FROM products
WHERE price > ANY (
    SELECT price
    FROM products
    WHERE category_id = (
        SELECT id
        FROM categories
        WHERE category_name = 'Accessories'
    )
)
ORDER BY price DESC;

-- Find products that are more expensive than every product in the Accessories category
SELECT
    product_name,
    price
FROM products
WHERE price > ALL (
    SELECT price
    FROM products
    WHERE category_id = (
        SELECT id
        FROM categories
        WHERE category_name = 'Accessories'
    )
)
ORDER BY price DESC;

-- Count how many orders each customer has placed using a correlated subquery
SELECT
    c.id,
    c.first_name,
    c.last_name,
    (
        SELECT COUNT(*)
        FROM orders o
        WHERE o.customer_id = c.id
    ) AS total_orders
FROM customers c
ORDER BY total_orders DESC;
