-- Display all products with their price and corresponding category name
SELECT
    p.product_name,
    p.price,
    c.category_name
FROM products AS p
INNER JOIN categories AS c
    ON p.category_id = c.category_id;

-- List all products belonging to the 'Books' category
SELECT
    p.product_name,
    p.price,
    c.category_name
FROM products AS p
INNER JOIN categories AS c
    ON p.category_id = c.category_id
WHERE c.category_name = 'Books';

-- Find products priced above 50 with their category name, sorted from most expensive
SELECT
    p.product_name,
    p.price,
    c.category_name
FROM products AS p
INNER JOIN categories AS c
    ON p.category_id = c.category_id
WHERE p.price > 50
ORDER BY p.price DESC;

-- Show products in 'Electronics' or 'Clothing' along with stock quantity and category
SELECT
    p.product_name,
    p.price,
    c.category_name,
    p.stock_quantity
FROM products AS p
INNER JOIN categories AS c
    ON p.category_id = c.category_id
WHERE c.category_name IN ('Electronics', 'Clothing');

-- Display all orders with customer names, order dates, and statuses
SELECT
    o.order_id,
    u.first_name,
    u.last_name,
    o.order_date,
    o.status
FROM orders AS o
INNER JOIN users AS u
    ON o.user_id = u.id;

-- Display all orders made by Liam Carter
SELECT
    o.order_id,
    u.first_name,
    u.last_name,
    o.status
FROM orders AS o
INNER JOIN users AS u
    ON o.user_id = u.id
WHERE u.first_name = 'Liam'
  AND u.last_name = 'Carter';

-- Display all paid orders with customer names, sorted by order ID
SELECT
    o.order_id,
    u.first_name,
    u.last_name,
    o.status
FROM orders AS o
INNER JOIN users AS u
    ON o.user_id = u.id
WHERE o.status = 'paid'
ORDER BY o.order_id ASC;

-- Display orders made by customers living in Boston or Seattle
SELECT
    o.order_id,
    u.first_name,
    u.last_name,
    u.city,
    o.status
FROM orders AS o
INNER JOIN users AS u
    ON o.user_id = u.id
WHERE u.city IN ('Boston', 'Seattle');

-- Display shipped orders with customer details, sorted by last name
SELECT
    o.order_id,
    u.first_name,
    u.last_name,
    u.email,
    u.phone,
    u.city,
    o.status
FROM orders AS o
INNER JOIN users AS u
    ON o.user_id = u.id
WHERE o.status = 'shipped'
ORDER BY u.last_name ASC;

-- Show order items with product names, quantities, unit prices, and line-item totals
SELECT
    oi.order_items_id,
    p.product_name,
    oi.quantity,
    oi.price_at_moment,
    oi.quantity * oi.price_at_moment AS line_total
FROM order_items AS oi
INNER JOIN products AS p
    ON p.product_id = oi.product_id;


-- Display all users and their orders, including users without orders
SELECT
    u.first_name,
    u.last_name,
    o.order_id,
    o.status
FROM users AS u
LEFT JOIN orders AS o
    ON u.id = o.user_id;

-- Display all categories and their products, including categories without products
SELECT
    c.category_id,
    c.category_name,
    p.product_name,
    p.price
FROM categories AS c
LEFT JOIN products AS p
    ON c.category_id = p.category_id;

-- Display all orders with customer information
SELECT
    o.order_id,
    o.status,
    u.first_name,
    u.last_name
FROM orders AS o
RIGHT JOIN users AS u
    ON u.id = o.user_id;

-- Display all users and all orders, including unmatched records
SELECT
    u.first_name,
    u.last_name,
    o.order_id,
    o.status
FROM users AS u
FULL JOIN orders AS o
    ON u.id = o.user_id;

-- Display all ordered products with order IDs and quantities
SELECT
    o.order_id,
    p.product_name,
    oi.quantity
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
JOIN products AS p
    ON oi.product_id = p.product_id;

-- Display order items with product names, quantities, unit prices, and line totals
SELECT
    o.order_id,
    p.product_name,
    oi.quantity,
    oi.price_at_moment,
    oi.quantity * oi.price_at_moment AS line_total
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
JOIN products AS p
    ON oi.product_id = p.product_id;

-- Display products from paid orders with their quantities
SELECT
    o.order_id,
    p.product_name,
    oi.quantity,
    o.status
FROM orders AS o
JOIN order_items AS oi
    ON o.order_id = oi.order_id
JOIN products AS p
    ON oi.product_id = p.product_id
WHERE o.status = 'paid';

-- Display all products purchased by Liam Carter with quantities and line totals
SELECT
    u.first_name,
    u.last_name,
    o.order_id,
    p.product_name,
    oi.quantity,
    oi.price_at_moment,
    oi.quantity * oi.price_at_moment AS line_total
FROM orders AS o
JOIN users AS u
    ON o.user_id = u.id
JOIN order_items AS oi
    ON o.order_id = oi.order_id
JOIN products AS p
    ON oi.product_id = p.product_id
WHERE u.first_name = 'Liam'
    AND u.last_name = 'Carter';

-- Generate all possible combinations of products and categories
SELECT
    p.product_name,
    c.category_name
FROM products AS p
CROSS JOIN categories AS c;