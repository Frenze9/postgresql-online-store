-- Calculate the total value of every order
WITH order_totals AS (
    SELECT
        o.id AS order_id,
        o.customer_id,
        o.status,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.id = oi.order_id
    GROUP BY o.id, o.customer_id, o.status
)
SELECT
    order_id,
    customer_id,
    status,
    order_total
FROM order_totals
ORDER BY order_total DESC;

-- Find customers whose total spending is higher than 1000
WITH customer_spending AS (
    SELECT
        c.id,
        c.first_name,
        c.last_name,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM customers c
    JOIN orders o
        ON c.id = o.customer_id
    JOIN order_items oi
        ON o.id = oi.order_id
    WHERE o.status IN ('paid', 'shipped', 'delivered')
    GROUP BY c.id, c.first_name, c.last_name
)
SELECT
    first_name,
    last_name,
    ROUND(total_spending, 2) AS total_spending
FROM customer_spending
WHERE total_spending > 1000
ORDER BY total_spending DESC;

-- Find the best-selling products by total quantity sold
WITH product_sales AS (
    SELECT
        p.id,
        p.product_name,
        SUM(oi.quantity) AS total_sold
    FROM products p
    JOIN order_items oi
        ON p.id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.id
    WHERE o.status IN ('paid', 'shipped', 'delivered')
    GROUP BY p.id, p.product_name
)
SELECT
    product_name,
    total_sold
FROM product_sales
ORDER BY total_sold DESC;

-- Calculate total spending and number of orders for each customer
WITH customer_orders AS (
    SELECT
        o.customer_id,
        COUNT(DISTINCT o.id) AS total_orders,
        SUM(oi.quantity * oi.unit_price) AS total_spending
    FROM orders o
    JOIN order_items oi
        ON o.id = oi.order_id
    WHERE o.status IN ('paid', 'shipped', 'delivered')
    GROUP BY o.customer_id
)
SELECT
    c.first_name,
    c.last_name,
    COALESCE(co.total_orders, 0) AS total_orders,
    COALESCE(ROUND(co.total_spending, 2), 0) AS total_spending
FROM customers c
LEFT JOIN customer_orders co
    ON c.id = co.customer_id
ORDER BY total_spending DESC;

-- Find categories whose total order value is higher than 1000
WITH category_sales AS (
    SELECT
        c.id,
        c.category_name,
        SUM(oi.quantity * oi.unit_price) AS total_order_value
    FROM categories c
    JOIN products p
        ON c.id = p.category_id
    JOIN order_items oi
        ON p.id = oi.product_id
    JOIN orders o
        ON oi.order_id = o.id
    WHERE o.status IN ('paid', 'shipped', 'delivered')
    GROUP BY c.id, c.category_name
)
SELECT
    category_name,
    ROUND(total_order_value, 2) AS total_order_value
FROM category_sales
WHERE total_order_value > 1000
ORDER BY total_order_value DESC;

-- Use multiple CTEs to find each customer's average order value
WITH order_totals AS (
    SELECT
        o.id AS order_id,
        o.customer_id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.id = oi.order_id
    WHERE o.status IN ('paid', 'shipped', 'delivered')
    GROUP BY o.id, o.customer_id
),
customer_averages AS (
    SELECT
        customer_id,
        AVG(order_total) AS average_order_value,
        COUNT(*) AS total_orders
    FROM order_totals
    GROUP BY customer_id
)
SELECT
    c.first_name,
    c.last_name,
    ROUND(ca.average_order_value, 2) AS average_order_value,
    ca.total_orders
FROM customer_averages ca
JOIN customers c
    ON ca.customer_id = c.id
ORDER BY average_order_value DESC;
