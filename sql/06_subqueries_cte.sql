-- Find products with a price higher than the average price
SELECT
    product_name,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
);

-- Find the most expensive product
SELECT
    product_name,
    price
FROM products
WHERE price = (
    SELECT MAX(price)
    FROM products
);

-- Find products with a price higher than the minimum price
SELECT
    product_name,
    price
FROM products
WHERE price > (
    SELECT MIN(price)
    FROM products
);

-- Find products with a price lower than the average price
SELECT
    product_name,
    price
FROM products
WHERE price < (
    SELECT AVG(price)
    FROM products
);

-- Find products belonging to the Books category
SELECT
    product_name,
    category_id
FROM products
WHERE category_id IN (
    SELECT category_id
    FROM categories
    WHERE category_name LIKE '%Book%'
);

-- Calculate the average order value
SELECT AVG(order_total) AS average_order_value
FROM (
    SELECT
        o.order_id,
        SUM(oi.quantity * oi.price_at_moment) AS order_total
    FROM orders AS o
    JOIN order_items AS oi
        ON o.order_id = oi.order_id
    GROUP BY o.order_id
) AS order_totals;

-- Find products with a price lower than the average price in their category
SELECT
    p.product_name,
    p.price,
    p.category_id
FROM products AS p
WHERE p.price < (
    SELECT AVG(p2.price)
    FROM products AS p2
    WHERE p2.category_id = p.category_id
);

-- Find the cheapest product in each category
SELECT
    p.product_name,
    p.price,
    p.category_id
FROM products AS p
WHERE p.price = (
    SELECT MIN(p2.price)
    FROM products AS p2
    WHERE p2.category_id = p.category_id
);

-- Find products with the highest price in their category
SELECT
    p.product_name,
    p.price,
    p.category_id
FROM products AS p
WHERE p.price = (
    SELECT MAX(p2.price)
    FROM products AS p2
    WHERE p2.category_id = p.category_id
);

-- Find products whose price is higher than the average price
-- but lower than the maximum price in their category
SELECT
    p.product_name,
    p.price,
    p.category_id
FROM products AS p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products AS p2
    WHERE p2.category_id = p.category_id
)
AND p.price < (
    SELECT MAX(p2.price)
    FROM products AS p2
    WHERE p2.category_id = p.category_id
);

-- Find products with the second-highest distinct price in their category
SELECT
    p.product_name,
    p.price,
    p.category_id
FROM products AS p
WHERE p.price = (
    SELECT DISTINCT p2.price
    FROM products AS p2
    WHERE p2.category_id = p.category_id
    ORDER BY p2.price DESC
    OFFSET 1
    LIMIT 1
);

-- Find products whose price is higher than the overall average
-- and at least 20% higher than the average price in their category
SELECT
    p.product_name,
    p.price,
    p.category_id
FROM products AS p
WHERE p.price > (
    SELECT AVG(p2.price)
    FROM products AS p2
)
AND p.price >= (
    SELECT AVG(p2.price) * 1.2
    FROM products AS p2
    WHERE p2.category_id = p.category_id
);

-- Find all products that have the highest price in their category
SELECT
    p.product_name,
    p.price,
    p.category_id
FROM products AS p
WHERE p.price = (
    SELECT MAX(p2.price)
    FROM products AS p2
    WHERE p2.category_id = p.category_id
);

-- Find products that have been ordered at least once
SELECT
    p.product_id,
    p.product_name,
    p.price
FROM products AS p
WHERE EXISTS (
    SELECT 1
    FROM order_items AS oi
    WHERE p.product_id = oi.product_id
)
ORDER BY p.product_name ASC;

-- Find products that have never been ordered
SELECT
    p.product_id,
    p.product_name,
    p.price
FROM products AS p
WHERE NOT EXISTS (
    SELECT 1
    FROM order_items AS oi
    WHERE p.product_id = oi.product_id
)
ORDER BY p.product_name ASC;

-- Find customers who have purchased at least one product from the Electronics category
SELECT
    u.id,
    u.first_name,
    u.last_name
FROM users AS u
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    JOIN order_items AS oi
        ON o.order_id = oi.order_id
    JOIN products AS p
        ON p.product_id = oi.product_id
    JOIN categories AS c
        ON p.category_id = c.category_id
    WHERE o.user_id = u.id
        AND c.category_name = 'Electronics'
)
ORDER BY
    u.last_name ASC,
    u.first_name ASC;

-- Find customers who have placed more than three orders
SELECT
    u.id,
    u.first_name,
    u.last_name
FROM users AS u
WHERE (
    SELECT COUNT(*)
    FROM orders AS o
    WHERE o.user_id = u.id
) > 3;

-- Find products whose price is greater than at least one product price in the Accessories category.
SELECT
    product_name,
    price
FROM products
WHERE price > ANY (
    SELECT p.price
    FROM products AS p
    JOIN categories AS c
        ON p.category_id = c.category_id
    WHERE c.category_name = 'Accessories'
)
ORDER BY product_name ASC;

-- Find products whose price is greater than the prices of all products in the Accessories category.
SELECT
    product_name,
    price
FROM products
WHERE price > ALL (
    SELECT p.price
    FROM products AS p
    JOIN categories AS c
        ON p.category_id = c.category_id
    WHERE c.category_name = 'Accessories'
)
ORDER BY product_name ASC;

-- Find products whose price is lower than at least one product price in the Electronics category.
SELECT
    product_name,
    price
FROM products
WHERE price < ANY (
    SELECT p.price
    FROM products AS p
    JOIN categories AS c
        ON p.category_id = c.category_id
    WHERE c.category_name = 'Electronics'
)
ORDER BY product_name ASC;

--Find products whose price is lower than the prices of all products in the Electronics category.
SELECT
    product_name,
    price
FROM products
WHERE price < ALL (
    SELECT p.price
    FROM products AS p
    JOIN categories AS c
        ON p.category_id = c.category_id
    WHERE c.category_name = 'Electronics'
)
ORDER BY product_name ASC;

-- Find products more expensive than every item in order #1
SELECT
    p.product_name,
    p.price
FROM products AS p
WHERE p.price > ALL (
    SELECT oi.price_at_moment
    FROM order_items AS oi
    WHERE oi.order_id = 1
)
ORDER BY p.product_name ASC;

-- Find orders with a total amount greater than at least one paid order
SELECT
    o.order_id,
    o.status,
    SUM(oi.quantity * oi.price_at_moment) AS order_total
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY
    o.order_id,
    o.status
HAVING SUM(oi.quantity * oi.price_at_moment) > ANY (
    SELECT SUM(oi2.quantity * oi2.price_at_moment)
    FROM orders AS o2
    INNER JOIN order_items AS oi2
        ON o2.order_id = oi2.order_id
    WHERE o2.status = 'paid'
    GROUP BY o2.order_id
)
ORDER BY o.order_id ASC;

-- Find categories that have at least one product more expensive than all products in Books
SELECT
    c.category_id,
    c.category_name
FROM categories AS c
WHERE EXISTS (
    SELECT 1
    FROM products AS p
    WHERE p.category_id = c.category_id
        AND p.price > ALL (
            SELECT p2.price
            FROM products AS p2
            INNER JOIN categories AS c2
                ON p2.category_id = c2.category_id
            WHERE c2.category_name = 'Books'
                AND p2.price IS NOT NULL
        )
)
ORDER BY c.category_name ASC;

-- Create a CTE named expensive_products that selects all products with a price greater than 200.
WITH expensive_products AS (
    SELECT
        product_id,
        product_name,
        price
    FROM products
    WHERE price > 200
)
SELECT *
FROM expensive_products;

-- Create a CTE named customer_orders that calculates the total number of orders for each customer.
WITH customer_orders AS (
    SELECT
        user_id,
        COUNT(*) AS total_orders
    FROM orders
    GROUP BY user_id
)
SELECT *
FROM customer_orders;

-- Find customers who have placed more than 2 orders
WITH customer_orders AS (
    SELECT
        o.user_id,
        COUNT(*) AS total_orders
    FROM orders AS o
    GROUP BY o.user_id
    HAVING COUNT(*) > 2
)
SELECT
    user_id,
    total_orders
FROM customer_orders;

-- Using two CTEs (customer_spending and store_revenue), find each customer's total spend
-- on completed orders ('paid', 'shipped') and their percentage share of total store revenue.
-- Sort by total spend from highest to lowest.
WITH customer_spending AS (
    SELECT
        u.id,
        u.first_name,
        u.last_name,
        COUNT(DISTINCT o.order_id) AS num_of_orders,
        SUM(oi.quantity * oi.price_at_moment) AS total_spent
    FROM users AS u
    JOIN orders AS o
        ON u.id = o.user_id
    JOIN order_items AS oi
        ON o.order_id = oi.order_id
    WHERE o.status IN ('paid', 'shipped')
    GROUP BY
        u.id,
        u.first_name,
        u.last_name
),
store_revenue AS (
    SELECT SUM(total_spent) AS grand_total
    FROM customer_spending
)
SELECT
    cs.first_name,
    cs.last_name,
    cs.num_of_orders,
    cs.total_spent,
    ROUND((cs.total_spent / sr.grand_total) * 100, 2) AS revenue_share_pct
FROM customer_spending AS cs
CROSS JOIN store_revenue AS sr
ORDER BY cs.total_spent DESC;

-- Create a CTE named sold_products containing distinct product IDs from completed orders ('paid', 'shipped').
-- Use it to find products with no completed sales, displaying their category, stock quantity,
-- price, and total unsold inventory value (stock_quantity * price).
WITH sold_products AS (
    SELECT DISTINCT
        oi.product_id
    FROM order_items AS oi
    JOIN orders AS o
        ON oi.order_id = o.order_id
    WHERE o.status IN ('paid', 'shipped')
)
SELECT
    p.product_name,
    c.category_name,
    p.stock_quantity,
    p.price,
    (p.stock_quantity * p.price) AS frozen_stock_value
FROM products AS p
JOIN categories AS c
    ON p.category_id = c.category_id
LEFT JOIN sold_products AS sp
    ON p.product_id = sp.product_id
WHERE sp.product_id IS NULL
ORDER BY frozen_stock_value DESC;