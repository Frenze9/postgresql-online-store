-- Update PostgreSQL statistics about the tables
ANALYZE customers;
ANALYZE products;
ANALYZE orders;
ANALYZE order_items;

-- Examine a query plan without executing the query
EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 1;

-- Examine the actual execution plan and execution time
EXPLAIN ANALYZE
SELECT *
FROM orders
WHERE customer_id = 1;

-- Examine the execution plan with buffer information
EXPLAIN (ANALYZE, BUFFERS)
SELECT *
FROM order_items
WHERE product_id = 4;

-- Examine a query that joins multiple tables
EXPLAIN ANALYZE
SELECT
    o.id,
    c.first_name,
    c.last_name,
    o.order_date
FROM orders o
JOIN customers c
    ON o.customer_id = c.id
WHERE o.customer_id = 1;

-- Examine a query that filters by status and sorts by date
EXPLAIN ANALYZE
SELECT
    id,
    order_date,
    status
FROM orders
WHERE status = 'delivered'
ORDER BY order_date;

-- Examine a query that calculates total spending per customer
EXPLAIN ANALYZE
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
GROUP BY c.id, c.first_name, c.last_name;

-- Display table sizes
SELECT
    relname AS table_name,
    pg_size_pretty(pg_total_relation_size(relid)) AS total_size
FROM pg_catalog.pg_statio_user_tables
ORDER BY pg_total_relation_size(relid) DESC;

-- Display index usage statistics
SELECT
    relname AS table_name,
    indexrelname AS index_name,
    idx_scan AS index_scans,
    idx_tup_read AS index_entries_read,
    idx_tup_fetch AS table_rows_fetched
FROM pg_stat_user_indexes
ORDER BY idx_scan DESC;
