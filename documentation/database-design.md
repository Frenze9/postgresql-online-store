# Database Design

## 1. About the Project

This is a PostgreSQL database for a small online store.

I built it to practise designing relational databases and working with SQL. It covers the main operations you'd expect from an online store: managing customers and products, organizing categories, creating orders, and keeping track of stock.

While building it, I also worked with joins, aggregations, subqueries, CTEs, window functions, indexes, and transactions.

## 2. Tables

The database has five tables, each responsible for a different part of the store.

| Table | What it stores |
|---|---|
| `customers` | Customer details, including names, email addresses, and countries. |
| `categories` | Product categories, such as Electronics and Furniture. |
| `products` | Product names, prices, available stock, and category IDs. |
| `orders` | Customer orders, their dates, and statuses. |
| `order_items` | Products included in each order, their quantities, and prices. |

I separated this information into different tables to avoid storing the same details in multiple places.

## 3. Entity Relationship Diagram

The diagram below shows the tables in the database
and how they are connected.

![Online Store ER Diagram](./erd.png)

## 4. Table Relationships

The tables are connected through primary and foreign keys.

The main relationships are:

- A customer can have multiple orders, but each order belongs to one customer.
- A category can contain multiple products, but each product belongs to one category.
- An order can contain multiple products, and a product can appear in multiple orders.

The last relationship is many-to-many. I handled it using the `order_items` table, which connects products with orders and stores the quantity and price of each item.

## 5. Primary and Foreign Keys

Every table has an `id` column that serves as its primary key. It gives each record a unique identifier.

Foreign keys are used to connect records between tables and make sure those connections are valid.

| Table | Foreign Key | References |
|---|---|---|
| `products` | `category_id` | `categories(id)` |
| `orders` | `customer_id` | `customers(id)` |
| `order_items` | `order_id` | `orders(id)` |
| `order_items` | `product_id` | `products(id)` |

For example, when creating an order, its `customer_id` must refer to an existing customer.

## 6. Constraints

I used several PostgreSQL constraints to prevent invalid or duplicate data.

- `NOT NULL` makes sure required fields aren't left empty.
- `UNIQUE` prevents duplicate values. I use it for customer emails and category names.
- `CHECK` validates values before they're inserted or updated. For example, product prices must be positive and stock cannot be below zero.
- `DEFAULT` sets a value automatically when one isn't provided.
- `ON DELETE RESTRICT` prevents deleting a customer or category if other records still reference it.
- `ON DELETE CASCADE` automatically deletes an order's items when that order is deleted.

There's also a unique constraint on `(order_id, product_id)` in `order_items`. This means the same product can't be added as two separate rows in one order.

## 7. Normalization

I organized the tables to reduce duplicated information and make updates easier.

**First Normal Form (1NF)**

Each column stores a single value, and every record has a primary key.

For example, customer names, email addresses, and countries are stored in separate columns instead of being combined into one field.

**Second Normal Form (2NF)**

A table must first satisfy 1NF. Then, every non-key attribute must depend on the whole candidate key, not just part of it.

In my `order_items` table, the combination of `order_id` and `product_id` is unique. The `quantity` and `unit_price` values describe that specific product within that specific order, so they depend on the whole combination.

The table also has its own `id` primary key, which makes it easier to reference individual order items.

**Third Normal Form (3NF)**

A table must satisfy 2NF, and non-key attributes must not depend on other non-key attributes.

I keep information about different entities in separate tables. For example, customer details are stored in `customers`, category names in `categories`, and product details in `products`.

This avoids repeating the same information across multiple tables and makes it easier to update records without creating inconsistencies.

### Functional Dependencies

Here are the main functional dependencies in the database:

- `customers`: `id` determines the customer's name, email, country, and registration date.
- `products`: `id` determines the product name, category, price, and stock.
- `orders`: `id` determines the customer, order date, and status.
- `order_items`: `(order_id, product_id)` determines the quantity and unit price of a product in a specific order.

For `order_items`, both IDs are needed because the same product can appear in different orders, potentially with different quantities and prices.

## 8. Product Prices in Orders

One detail worth mentioning is the `unit_price` column in `order_items`.

It stores the price of a product at the time it was purchased.

This is important because product prices can change. If a product costs €100 when someone buys it and its price increases to €120 later, the old order should still show €100.

That's why each order item has its own stored price instead of always using the current price from the `products` table.

## 9. Indexes and Performance

I added indexes to several columns that are used when filtering or joining tables.

The indexes I created are:

- `orders.customer_id`
- `orders.status`
- `order_items.order_id`
- `order_items.product_id`
- A composite index on `orders(status, order_date)`

PostgreSQL also creates indexes automatically for primary keys and unique constraints, so I didn't need to create those manually.

I used `EXPLAIN` and `EXPLAIN ANALYZE` to look at query execution plans and understand how PostgreSQL processes different queries.

## 10. Transactions

I also included examples of transactions to practise handling operations that depend on each other.

A good example is placing an order. The database needs to create the order, add its items, and decrease the available stock.

These changes should happen together. If the product doesn't have enough stock, the order shouldn't be created either.

I practised using:

- `BEGIN` to start a transaction.
- `COMMIT` to save changes.
- `ROLLBACK` to undo changes.
- `SAVEPOINT` to roll back part of a transaction.

I also used a data-modifying CTE to handle stock updates and order creation together.