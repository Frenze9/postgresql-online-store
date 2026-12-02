-- Find how many orders belong to each status
SELECT
    status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY status
ORDER BY total_orders DESC;

-- Find how many units of each product were ordered
SELECT
    p.id,
    p.product_name,
    COALESCE(SUM(oi.quantity), 0) AS total_sold
FROM products p
LEFT JOIN order_items oi
    ON p.id = oi.product_id
GROUP BY p.id, p.product_name
ORDER BY total_sold DESC;

-- Calculate the total value of items ordered in each category
SELECT
    c.category_name,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_order_value
FROM categories c
JOIN products p
    ON c.id = p.category_id
JOIN order_items oi
    ON p.id = oi.product_id
GROUP BY c.id, c.category_name
ORDER BY total_order_value DESC;

-- Calculate the average value of an order 
SELECT
    ROUND(AVG(order_total), 2) AS average_order_value
FROM (
    SELECT
        o.id,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.id = oi.order_id
    WHERE o.status IN ('paid', 'shipped', 'delivered')
    GROUP BY o.id
) AS order_totals;


-- Find categories whose average product price is higher than the average price of all products.
SELECT
    c.category_name,
    ROUND(AVG(p.price), 2) AS average_price
FROM categories c
JOIN products p
    ON c.id = p.category_id
GROUP BY c.id, c.category_name
HAVING AVG(p.price) > (
    SELECT AVG(price)
    FROM products
)
ORDER BY average_price DESC;


-- Display the number of delivered, shipped, paid, pending and cancelled orders in one result row.
SELECT
    COUNT(*) FILTER (WHERE status = 'delivered') AS delivered_orders,
    COUNT(*) FILTER (WHERE status = 'shipped') AS shipped_orders,
    COUNT(*) FILTER (WHERE status = 'paid') AS paid_orders,
    COUNT(*) FILTER (WHERE status = 'pending') AS pending_orders,
    COUNT(*) FILTER (WHERE status = 'cancelled') AS cancelled_orders
FROM orders;
