INSERT INTO categories (category_name)
VALUES
    ('Electronics'),
    ('Computers'),
    ('Smartphones'),
    ('Furniture'),
    ('Accessories');


INSERT INTO customers
    (first_name, last_name, email, country)
VALUES
    ('Alex', 'Smith', 'alex.smith@gmail.com', 'Slovakia'),
    ('Maria', 'Johnson', 'maria.johnson@gmail.com', 'Germany'),
    ('John', 'Williams', 'john.williams@gmail.com', 'USA'),
    ('Kate', 'Brown', 'kate.brown@gmail.com', 'Poland'),
    ('Peter', 'Davis', 'peter.davis@gmail.com', 'Ukraine'),
    ('Anna', 'Miller', 'anna.miller@gmail.com', 'Slovakia'),
    ('David', 'Wilson', 'david.wilson@gmail.com', 'Germany'),
    ('Emma', 'Taylor', 'emma.taylor@gmail.com', 'Czech Republic'),
    ('Michael', 'Anderson', 'michael.anderson@gmail.com', 'USA'),
    ('Sophia', 'Thomas', 'sophia.thomas@gmail.com', 'Poland');


INSERT INTO products
    (category_id, product_name, price, stock)
VALUES
    -- category_id = 1
    (1, 'Samsung 55-inch TV', 699.99, 15),
    (1, 'Sony Bluetooth Speaker', 89.99, 30),
    (1, 'JBL Headphones', 129.99, 25),
    -- category_id = 2
    (2, 'Lenovo ThinkPad E14', 899.99, 12),
    (2, 'MacBook Air M3', 1199.99, 8),
    (2, 'Gaming Desktop PC', 1499.99, 5),
    -- category_id = 3
    (3, 'Samsung Galaxy S24', 799.99, 20),
    (3, 'iPhone 15', 899.99, 18),
    (3, 'Google Pixel 8', 599.99, 10),
    -- category_id = 4
    (4, 'Office Chair', 199.99, 14),
    (4, 'Wooden Desk', 349.99, 7),
    (4, 'Bookshelf', 119.99, 9),
    -- category_id = 5
    (5, 'Wireless Mouse', 29.99, 50),
    (5, 'Mechanical Keyboard', 79.99, 35),
    (5, 'Laptop Backpack', 49.99, 40);


INSERT INTO orders (customer_id, order_date, status)
VALUES
    (1, '2026-10-01 10:30:00', 'delivered'),
    (2, '2026-10-02 14:15:00', 'delivered'),
    (3, '2026-10-03 09:45:00', 'shipped'),
    (1, '2026-10-05 16:20:00', 'paid'),
    (4, '2026-10-06 11:00:00', 'delivered'),
    (5, '2026-10-08 13:30:00', 'pending'),
    (6, '2026-10-10 15:45:00', 'delivered'),
    (7, '2026-10-12 12:00:00', 'cancelled'),
    (8, '2026-10-15 17:30:00', 'shipped'),
    (9, '2026-10-17 10:15:00', 'delivered'),
    (10, '2026-10-19 14:45:00', 'paid'),
    (2, '2026-10-21 09:30:00', 'delivered'),
    (3, '2026-10-23 11:20:00', 'pending'),
    (5, '2026-10-25 16:00:00', 'shipped'),
    (1, '2026-10-27 12:30:00', 'delivered');


INSERT INTO order_items
    (order_id, product_id, quantity, unit_price)
VALUES
    -- Order 1: Alex
    (1, 4, 1, 899.99),
    (1, 13, 2, 29.99),
    -- Order 2: Maria
    (2, 7, 1, 799.99),
    (2, 15, 1, 49.99),
    -- Order 3: John
    (3, 5, 1, 1199.99),
    -- Order 4: Alex
    (4, 8, 1, 899.99),
    (4, 14, 1, 79.99),
    -- Order 5: Kate
    (5, 10, 2, 199.99),
    (5, 13, 1, 29.99),
    -- Order 6: Peter
    (6, 6, 1, 1499.99),
    (6, 12, 1, 119.99),
    -- Order 7: Anna
    (7, 9, 1, 599.99),
    (7, 15, 2, 49.99),
    -- Order 8: David
    (8, 11, 1, 349.99),
    -- Order 9: Emma
    (9, 3, 1, 129.99),
    (9, 14, 1, 79.99),
    -- Order 10: Michael
    (10, 5, 1, 1199.99),
    (10, 13, 2, 29.99),
    -- Order 11: Sophia
    (11, 7, 1, 799.99),
    -- Order 12: Maria
    (12, 4, 1, 899.99),
    (12, 15, 1, 49.99),
    -- Order 13: John
    (13, 2, 2, 89.99),
    -- Order 14: Peter
    (14, 8, 1, 899.99),
    (14, 14, 1, 79.99),
    -- Order 15: Alex
    (15, 1, 1, 699.99),
    (15, 13, 1, 29.99);
