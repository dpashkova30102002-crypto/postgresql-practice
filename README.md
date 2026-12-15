# PostgreSQL Practice – Online Store Database

## About the Project

This project is a relational database for a fictional online store, developed using PostgreSQL and PyCharm.

The project was created as part of my practical learning journey in SQL and database management. Its main purpose is to practice database design, data manipulation, querying, and analysis using SQL.

The database represents a simple e-commerce system where customers can browse products, place orders, and purchase items from different categories.

The project includes database creation, sample data, and SQL queries ranging from basic data retrieval to advanced subqueries and Common Table Expressions (CTEs).

## Technologies & Tools

- **PostgreSQL** – relational database management system.
- **SQL** – database creation, data manipulation, and querying.
- **PyCharm** – development environment used to create and execute SQL scripts.
- **Git & GitHub** – version control and project hosting.

## Database Structure

The database is called `shop_db` and consists of five related tables:

| Table | Description |
|---|---|
| `users` | Stores customer information |
| `categories` | Stores product categories |
| `products` | Stores product details, prices, and stock quantities |
| `orders` | Stores customer orders and their statuses |
| `order_items` | Stores products included in each order |

### Database Relationships

- One user can have multiple orders.
- One category can contain multiple products.
- One order can contain multiple products.
- One product can appear in multiple orders.
- The `order_items` table connects orders and products through foreign keys.

## Project Structure

```text
postgresql-practice/
│
├── sql/
│   ├── 01_create_tables.sql
│   ├── 02_insert_data.sql
│   ├── 03_select_queries.sql
│   ├── 04_joins.sql
│   ├── 05_aggregations.sql
│   └── 06_subqueries_cte.sql
│
└── README.md
```

## SQL Concepts Covered

### 1. Database Creation and Data Modeling
- CREATE DATABASE
- CREATE TABLE
- Primary Keys (PRIMARY KEY)
- Foreign Keys (FOREIGN KEY)
- Constraints: NOT NULL, UNIQUE, CHECK, DEFAULT
- Data types and SERIAL

### 2. Data Manipulation
- INSERT INTO
- RETURNING

### 3. Basic Queries and Filtering
- SELECT
- WHERE
- AND, OR, NOT
- IN, BETWEEN
- LIKE, ILIKE
- ORDER BY
- LIMIT, OFFSET
- DISTINCT
- IS NULL, IS NOT NULL
- COALESCE

### 4. Joins
- INNER JOIN
- LEFT JOIN
- RIGHT JOIN
- FULL JOIN
- CROSS JOIN
- Joining multiple tables

### 5. Aggregate Functions and Data Analysis
- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()
- GROUP BY
- HAVING
- ROUND()
- CASE WHEN

### 6. Subqueries and CTEs
- Scalar subqueries
- Subqueries in WHERE and FROM
- Correlated subqueries
- EXISTS and NOT EXISTS
- ANY and ALL
- Common Table Expressions (WITH)
- Multiple CTEs
- Revenue calculations and percentage analysis

## Example Queries

Some practical tasks implemented in this project:

- Finding products priced above the average product price.
- Identifying the most expensive and cheapest products in each category.
- Finding customers who have placed multiple orders.
- Identifying products that have never been ordered.
- Calculating total customer spending.
- Calculating the average order value.
- Analyzing store revenue and each customer's percentage contribution.
- Identifying products without completed sales.
- Calculating the value of unsold inventory.

## How to Run the Project

1. Install PostgreSQL.
2. Open the project in PyCharm.
3. Connect PyCharm to your PostgreSQL server.
4. Create the database:

```sql
CREATE DATABASE shop_db;
```

5. Connect to the `shop_db` database.
6. Open the `sql` directory.
7. Execute the SQL scripts in the following order:

```text
01_create_tables.sql
02_insert_data.sql
03_select_queries.sql
04_joins.sql
05_aggregations.sql
06_subqueries_cte.sql
```

**Note:** The database must be created before executing the table creation script. Run the scripts in order to ensure that tables and sample data are available for subsequent queries.

## Learning Outcomes

Through this project, I gained practical experience in:

- Designing relational database structures.
- Creating tables and defining relationships.
- Maintaining data integrity using constraints.
- Retrieving and manipulating data with SQL.
- Combining data from multiple related tables.
- Performing data analysis using aggregate functions.
- Writing nested and correlated subqueries.
- Using EXISTS, NOT EXISTS, ANY, and ALL.
- Organizing complex queries with CTEs.
- Solving practical e-commerce data analysis tasks.

## Project Status

Completed as a personal learning project.

This project represents my practical experience with PostgreSQL, SQL querying, and relational database design.