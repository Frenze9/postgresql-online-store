-- Rank all products by price from most expensive to cheapest
SELECT
    product_name,
    price,
    ROW_NUMBER() OVER (ORDER BY price DESC) AS price_position
FROM products
ORDER BY price DESC;

-- Rank products by price within each category
SELECT
    c.category_name,
    p.product_name,
    p.price,
    RANK() OVER (
        PARTITION BY c.id
        ORDER BY p.price DESC
    ) AS category_rank
FROM products p
JOIN categories c
    ON p.category_id = c.id
ORDER BY c.category_name, category_rank;

-- Compare ROW_NUMBER, RANK and DENSE_RANK
SELECT
    product_name,
    price,
    ROW_NUMBER() OVER (ORDER BY price DESC) AS row_number,
    RANK() OVER (ORDER BY price DESC) AS price_rank,
    DENSE_RANK() OVER (ORDER BY price DESC) AS dense_rank
FROM products
ORDER BY price DESC;

-- Calculate each product's percentage of total product inventory value
SELECT
    product_name,
    price,
    stock,
    price * stock AS inventory_value,
    ROUND(
        100.0 * (price * stock) /
        SUM(price * stock) OVER (),
        2
    ) AS percentage_of_inventory_value
FROM products
ORDER BY inventory_value DESC;

-- Calculate a running total of order values by order date
WITH order_totals AS (
    SELECT
        o.id AS order_id,
        o.order_date,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.id = oi.order_id
    WHERE o.status IN ('paid', 'shipped', 'delivered')
    GROUP BY o.id, o.order_date
)
SELECT
    order_id,
    order_date,
    ROUND(order_total, 2) AS order_total,
    ROUND(
        SUM(order_total) OVER (
            ORDER BY order_date, order_id
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
        ),
        2
    ) AS running_total
FROM order_totals
ORDER BY order_date, order_id;

-- Compare each order's value with the previous order's value
WITH order_totals AS (
    SELECT
        o.id AS order_id,
        o.order_date,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.id = oi.order_id
    GROUP BY o.id, o.order_date
)
SELECT
    order_id,
    order_date,
    ROUND(order_total, 2) AS order_total,
    ROUND(
        LAG(order_total) OVER (
            ORDER BY order_date, order_id
        ),
        2
    ) AS previous_order_value,
    ROUND(
        order_total - LAG(order_total) OVER (
            ORDER BY order_date, order_id
        ),
        2
    ) AS difference_from_previous
FROM order_totals
ORDER BY order_date, order_id;

-- Find the most expensive product in each category
WITH ranked_products AS (
    SELECT
        c.category_name,
        p.product_name,
        p.price,
        ROW_NUMBER() OVER (
            PARTITION BY c.id
            ORDER BY p.price DESC
        ) AS product_rank
    FROM products p
    JOIN categories c
        ON p.category_id = c.id
)
SELECT
    category_name,
    product_name,
    price
FROM ranked_products
WHERE product_rank = 1
ORDER BY category_name;

-- Calculate the average order value for each customer and compare every order with that customer's average
WITH order_totals AS (
    SELECT
        o.id AS order_id,
        o.customer_id,
        o.order_date,
        SUM(oi.quantity * oi.unit_price) AS order_total
    FROM orders o
    JOIN order_items oi
        ON o.id = oi.order_id
    WHERE o.status IN ('paid', 'shipped', 'delivered')
    GROUP BY o.id, o.customer_id, o.order_date
)
SELECT
    order_id,
    customer_id,
    ROUND(order_total, 2) AS order_total,
    ROUND(
        AVG(order_total) OVER (
            PARTITION BY customer_id
        ),
        2
    ) AS customer_average_order_value,
    ROUND(
        order_total - AVG(order_total) OVER (
            PARTITION BY customer_id
        ),
        2
    ) AS difference_from_customer_average
FROM order_totals
ORDER BY customer_id, order_date;
