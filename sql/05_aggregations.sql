-- Count the total number of users
SELECT COUNT(id) AS user_count
FROM users;

-- Calculate the total stock quantity of all products
SELECT SUM(stock_quantity) AS total_stock
FROM products;

-- Calculate the average price of all products
SELECT AVG(price) AS avg_price
FROM products;

-- Find the minimum and maximum product prices
SELECT
    MIN(price) AS min_price,
    MAX(price) AS max_price
FROM products;

-- Count the number of products in each category
SELECT
    category_id,
    COUNT(*) AS product_count
FROM products
GROUP BY category_id;

-- Count the number of orders for each user
SELECT
    user_id,
    COUNT(*) AS order_count
FROM orders
GROUP BY user_id;

-- Calculate the average product price in each category
SELECT
    category_id,
    AVG(price) AS avg_price
FROM products
GROUP BY category_id;

-- Calculate the total stock quantity for each category
SELECT
    category_id,
    SUM(stock_quantity) AS sum_quantity
FROM products
GROUP BY category_id;

-- Count the number of different products in each order
SELECT
    order_id,
    COUNT(*) AS product_count
FROM order_items
GROUP BY order_id;

-- Count orders grouped by status and sort by order count
SELECT
    status,
    COUNT(*) AS status_count
FROM orders
GROUP BY status
ORDER BY status_count DESC;

-- Display order statuses with more than one order
SELECT
    status,
    COUNT(*) AS status_count
FROM orders
GROUP BY status
HAVING COUNT(*) > 1;

-- Display users who have placed more than one order
SELECT
    u.id,
    COUNT(o.order_id) AS order_count
FROM users AS u
JOIN orders AS o
    ON u.id = o.user_id
GROUP BY u.id
HAVING COUNT(o.order_id) > 1;

-- Display categories with an average product price greater than 50
SELECT
    c.category_id,
    c.category_name,
    ROUND(AVG(p.price), 2) AS avg_price
FROM products AS p
INNER JOIN categories AS c
    ON p.category_id = c.category_id
GROUP BY
    c.category_id,
    c.category_name
HAVING AVG(p.price) > 50
ORDER BY avg_price DESC;

-- Display users who have placed exactly two orders
SELECT
    u.id,
    u.first_name,
    u.last_name,
    COUNT(o.order_id) AS order_count
FROM users AS u
JOIN orders AS o
    ON u.id = o.user_id
GROUP BY
    u.id,
    u.first_name,
    u.last_name
HAVING COUNT(o.order_id) = 2;

-- Display categories with a total stock quantity greater than 50
SELECT
    c.category_id,
    c.category_name,
    SUM(p.stock_quantity) AS total_stock
FROM categories AS c
JOIN products AS p
    ON c.category_id = p.category_id
GROUP BY
    c.category_id,
    c.category_name
HAVING SUM(p.stock_quantity) > 50;

-- Display categories with an average product price below 100 and sort by average price
SELECT
    c.category_name,
    AVG(p.price) AS avg_price
FROM categories AS c
JOIN products AS p
    ON c.category_id = p.category_id
GROUP BY
    c.category_id,
    c.category_name
HAVING AVG(p.price) < 100
ORDER BY avg_price ASC;

-- Display users whose total order value is greater than 500
SELECT
    u.id,
    u.first_name,
    u.last_name,
     SUM(oi.price_at_moment * oi.quantity) AS total_spent
FROM users AS u
JOIN orders AS o
    ON u.id = o.user_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY
    u.id,
    u.first_name,
    u.last_name
HAVING SUM(oi.price_at_moment * oi.quantity) > 500;

-- Calculate the average order value
SELECT
    o.order_id,
    SUM(quantity * price_at_moment) AS order_total
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
GROUP BY o.order_id;

-- Classify products based on their price
SELECT
    product_name,
    price,
    CASE
        WHEN price < 30 THEN 'Cheap'
        WHEN price < 100 THEN 'Medium'
        ELSE 'Expensive'
    END AS price_category
FROM products;

-- Count paid and cancelled orders
SELECT
    COUNT(CASE WHEN status = 'paid' THEN 1 END) AS paid_orders,
    COUNT(CASE WHEN status = 'cancelled' THEN 1 END) AS cancelled_orders
FROM orders;

-- Classify orders based on their status
SELECT
    order_id,
    status,
    CASE
        WHEN status = 'paid' THEN 'Completed'
        WHEN status = 'shipped' THEN 'On the way'
        WHEN status = 'pending' THEN 'Waiting'
        ELSE 'Cancelled'
    END AS order_category
FROM orders;

-- Display customers with more than 500 in total paid orders
SELECT
    u.id,
    u.first_name,
    u.last_name,
    COUNT(DISTINCT o.order_id) AS orders_count,
    SUM(oi.quantity * oi.price_at_moment) AS total_spent
FROM users AS u
JOIN orders AS o
    ON u.id = o.user_id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
WHERE o.status = 'paid'
GROUP BY
    u.id,
    u.first_name,
    u.last_name
HAVING SUM(oi.quantity * oi.price_at_moment) > 500
ORDER BY total_spent DESC, u.last_name ASC;