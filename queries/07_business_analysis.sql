-- Find the top 5 customers by total spending (not including pending and cancelled orders)
SELECT
    c.id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.id) AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spending
FROM customers c
JOIN orders o
    ON c.id = o.customer_id
JOIN order_items oi
    ON o.id = oi.order_id
WHERE o.status IN ('paid', 'shipped', 'delivered')
GROUP BY c.id, c.first_name, c.last_name
ORDER BY total_spending DESC
LIMIT 5;

-- Find the top 5 best-selling products by quantity
SELECT
    p.product_name,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_sales
FROM products p
JOIN order_items oi
    ON p.id = oi.product_id
JOIN orders o
    ON oi.order_id = o.id
WHERE o.status IN ('paid', 'shipped', 'delivered')
GROUP BY p.id, p.product_name
ORDER BY units_sold DESC
LIMIT 5;

-- Find the categories generating the highest sales value
SELECT
    c.category_name,
    SUM(oi.quantity) AS units_sold,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_sales
FROM categories c
JOIN products p
    ON c.id = p.category_id
JOIN order_items oi
    ON p.id = oi.product_id
JOIN orders o
    ON oi.order_id = o.id
WHERE o.status IN ('paid', 'shipped', 'delivered')
GROUP BY c.id, c.category_name
ORDER BY total_sales DESC;

-- Calculate monthly sales value
SELECT
    DATE_TRUNC('month', o.order_date) AS sales_month,
    COUNT(DISTINCT o.id) AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS monthly_sales
FROM orders o
JOIN order_items oi
    ON o.id = oi.order_id
WHERE o.status IN ('paid', 'shipped', 'delivered')
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY sales_month;

-- Find products with low stock. (products with less than 10 units available)
SELECT
    product_name,
    stock,
    price
FROM products
WHERE stock < 10
ORDER BY stock ASC;

-- Find orders that have not yet been completed (pending and shipped considered unfinished)
SELECT
    o.id AS order_id,
    c.first_name,
    c.last_name,
    o.order_date,
    o.status,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS order_total
FROM orders o
JOIN customers c
    ON o.customer_id = c.id
JOIN order_items oi
    ON o.id = oi.order_id
WHERE o.status IN ('pending', 'shipped')
GROUP BY o.id, c.first_name, c.last_name, o.order_date, o.status
ORDER BY o.order_date;

-- Find customers who have placed more than one qualifying order
SELECT
    c.id,
    c.first_name,
    c.last_name,
    COUNT(DISTINCT o.id) AS total_orders,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spending
FROM customers c
JOIN orders o
    ON c.id = o.customer_id
JOIN order_items oi
    ON o.id = oi.order_id
WHERE o.status IN ('paid', 'shipped', 'delivered')
GROUP BY c.id, c.first_name, c.last_name
HAVING COUNT(DISTINCT o.id) > 1
ORDER BY total_orders DESC, total_spending DESC;

-- Calculate the percentage of orders in each status
SELECT
    status,
    COUNT(*) AS total_orders,
    ROUND(
        100.0 * COUNT(*) / SUM(COUNT(*)) OVER (),
        2
    ) AS percentage_of_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

-- Rank customers by total spending and assign a separate ranking for each customer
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
    ROUND(total_spending, 2) AS total_spending,
    RANK() OVER (ORDER BY total_spending DESC) AS customer_rank
FROM customer_spending
ORDER BY customer_rank;

-- Find products whose sales value is above the average product sales value
WITH product_sales AS (
    SELECT
        p.id,
        p.product_name,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_sales
    FROM products p
    LEFT JOIN order_items oi
        ON p.id = oi.product_id
    LEFT JOIN orders o
        ON oi.order_id = o.id
        AND o.status IN ('paid', 'shipped', 'delivered')
    GROUP BY p.id, p.product_name
)
SELECT
    product_name,
    ROUND(total_sales, 2) AS total_sales
FROM product_sales
WHERE total_sales > (
    SELECT AVG(total_sales)
    FROM product_sales
)
ORDER BY total_sales DESC;
