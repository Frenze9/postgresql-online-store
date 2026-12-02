# PostgreSQL Online Store

A small online store database built with PostgreSQL.

I started this project to improve my SQL skills and get more practical experience with relational databases. I wanted to build something where I could work with real database relationships, write different types of queries, and understand how PostgreSQL handles data.

The project includes five related tables, sample data, and SQL queries covering everything from basic operations to business analysis and performance optimization.

## Database Structure

The database has five main tables:

- `customers` – customer information.
- `categories` – product categories.
- `products` – products, prices, and available stock.
- `orders` – customer orders and their statuses.
- `order_items` – products included in each order, their quantities, and purchase prices.

The tables are connected through primary and foreign keys. I also used constraints to prevent invalid data and keep relationships consistent.

## Technologies

- PostgreSQL
- SQL
- Visual Studio Code
- pgAdmin

## What I've Practised

While working on this project, I've covered quite a few SQL topics:

- Creating tables and defining relationships
- Primary keys, foreign keys, and constraints
- INSERT, UPDATE, and DELETE
- INNER JOIN and LEFT JOIN
- GROUP BY, HAVING, and aggregate functions
- Subqueries and correlated subqueries
- Common Table Expressions (CTEs)
- Window functions (ROW_NUMBER, RANK, LAG)
- Business and sales analysis
- Indexes and query optimization
- EXPLAIN and EXPLAIN ANALYZE
- Transactions, SAVEPOINT, COMMIT, and ROLLBACK

## Example Queries

I wrote queries to answer questions that could come up when working with an online store:

- Which products are the most expensive?
- What are the best-selling products?
- Which customers spend the most?
- Which categories generate the highest sales?
- How much does the store sell each month?
- Which products are running low on stock?
- How are orders distributed by status?

All queries are organized into separate files in the `queries/` directory.

## Database Design

The database is built around five related tables. The `order_items` table connects orders and products, allowing each order to contain multiple products.

I also documented the table relationships, constraints, normalization, and functional dependencies.

You can find more details here: [Database Design](documentation/database-design.md).

### Entity Relationship Diagram

![Online Store ER Diagram](documentation/erd.png)

## Project Structure

```text
postgresql-online-store/
│
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   └── 03_indexes.sql
│
├── documentation/
│   ├── database-design.md
│   └── erd.png
│
├── queries/
│   ├── 01_basic_queries.sql
│   ├── 02_joins.sql
│   ├── 03_aggregations.sql
│   ├── 04_subqueries.sql
│   ├── 05_ctes.sql
│   ├── 06_window_functions.sql
│   ├── 07_business_analysis.sql
│   ├── 08_performance_analysis.sql
│   └── 09_transactions.sql
│
└── README.md
```

## How to Run

You'll need PostgreSQL installed.

1. Clone the repository:

   ```bash
   git clone https://github.com/Frenze9/postgresql-online-store.git
   ```

2. Create a database called `online_store`.

3. Open the project in VS Code or pgAdmin and connect to the database.

4. Run the scripts from the `database/` directory in this order:

   - `01_create_tables.sql`
   - `02_insert_data.sql`
   - `03_indexes.sql`

5. Once the data is inserted, you can start exploring the queries in the `queries/` directory.

**Note:** The creation and data insertion scripts are intended for a fresh database. If you want to run everything again from scratch, recreate the database first.

## What I Learned

This project gave me a chance to put SQL concepts into practice instead of studying them separately.

I got more comfortable working with multiple related tables, writing queries to analyse data, using CTEs and window functions, and understanding how indexes and transactions work in PostgreSQL.

I also learned more about database structure and how to keep data consistent when different tables depend on each other.