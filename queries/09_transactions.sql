--TRANSACTION: Start a transaction and commit a stock update
BEGIN;

UPDATE products
SET stock = stock - 1
WHERE id = 4
  AND stock >= 1;

-- Check the updated stock inside the transaction
SELECT id, product_name, stock
FROM products
WHERE id = 4;

COMMIT;


--TRANSACTION: Start a transaction and roll back a stock update
BEGIN;

UPDATE products
SET stock = stock - 5
WHERE id = 4;

-- Check the temporary stock value
SELECT id, product_name, stock
FROM products
WHERE id = 4;

-- Undo the update
ROLLBACK;

-- Check that the original stock was restored
SELECT id, product_name, stock
FROM products
WHERE id = 4;


--TRANSACTION: Use a savepoint to undo only part of a transaction
BEGIN;

UPDATE products
SET stock = stock - 1
WHERE id = 4;

SAVEPOINT after_stock_update;

UPDATE products
SET price = price + 100
WHERE id = 4;

-- Undo only the price update
ROLLBACK TO SAVEPOINT after_stock_update;

-- The stock update remains, but the price is restored
SELECT id, product_name, price, stock
FROM products
WHERE id = 4;

-- Save the remaining changes
COMMIT;


-- TRANSACTION: Create an order and update stock in one transaction
-- Safe purchase transaction using a data-modifying CTE
-- This creates an order only if sufficient stock is available.

BEGIN;

WITH stock_update AS (
    UPDATE products
    SET stock = stock - 1
    WHERE id = 4
      AND stock >= 1
    RETURNING id, price
),
new_order AS (
    INSERT INTO orders (customer_id, status)
    SELECT 1, 'paid'
    FROM stock_update
    RETURNING id
)
INSERT INTO order_items (order_id, product_id, quantity, unit_price)
SELECT
    new_order.id,
    stock_update.id,
    1,
    stock_update.price
FROM new_order
CROSS JOIN stock_update;

-- Inspect what was inserted before committing
SELECT *
FROM orders
ORDER BY id DESC
LIMIT 1;

COMMIT;

-- Inspect the result of the purchase
SELECT
    o.id AS order_id,
    o.status,
    p.product_name,
    oi.quantity,
    oi.unit_price,
    p.stock AS remaining_stock
FROM orders o
JOIN order_items oi
    ON o.id = oi.order_id
JOIN products p
    ON oi.product_id = p.id
WHERE o.id = 16;
