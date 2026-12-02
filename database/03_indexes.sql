-- Create an index for finding orders by customer
CREATE INDEX idx_orders_customer_id
ON orders(customer_id);

-- Create an index for filtering orders by status
CREATE INDEX idx_orders_status
ON orders(status);

-- Create an index for finding order items by order
CREATE INDEX idx_order_items_order_id
ON order_items(order_id);

-- Create an index for finding order items by product
CREATE INDEX idx_order_items_product_id
ON order_items(product_id);

-- Create a composite index for filtering orders by status and sorting them by date
CREATE INDEX idx_orders_status_date
ON orders(status, order_date);

-- Display all indexes belonging to the current schema
SELECT
    tablename,
    indexname,
    indexdef
FROM pg_indexes
WHERE schemaname = 'public'
ORDER BY tablename, indexname;

-- Check the size of indexes in the current schema
SELECT
    indexrelname AS index_name,
    pg_size_pretty(pg_relation_size(indexrelid)) AS index_size
FROM pg_stat_user_indexes
ORDER BY pg_relation_size(indexrelid) DESC;
