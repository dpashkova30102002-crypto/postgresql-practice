-- Retrieve all records from the users table
SELECT *
FROM users;

-- Get customer names and email addresses
SELECT first_name, last_name, email
FROM users;

-- List all products with their price and available stock
SELECT product_name, price, stock_quantity
FROM products;

-- Find products cheaper than 50
SELECT product_name, price
FROM products
WHERE price < 50;

-- Find customers located in Austin
SELECT first_name, last_name
FROM users
WHERE city = 'Austin';

-- Retrieve all paid orders
SELECT order_id, status
FROM orders
WHERE status = 'paid';

-- Find products priced at 50 or more
SELECT product_name
FROM products
WHERE price >= 50;

-- Find customers who do not live in Austin
SELECT first_name, last_name
FROM users
WHERE city != 'Austin';

-- Find orders whose status is not “canceled”
SELECT order_id, status
FROM orders
WHERE status <> 'cancelled';

-- Find products with 15 or fewer units left in stock
SELECT product_name, stock_quantity
FROM products
WHERE stock_quantity <= 15;

-- Find products that cost less than 100 AND have more than 15 in stock.
SELECT product_name, price, stock_quantity
FROM products
WHERE price < 100
AND stock_quantity > 15;

-- Find customers from Austin OR Seattle.
SELECT first_name, last_name, city
FROM users
WHERE city IN ('Austin', 'Seattle');

-- Find orders with a status of “paid” OR “shipped.”
SELECT order_id, status
FROM orders
WHERE status = 'paid'
OR status = 'shipped';

-- Find products that do NOT belong to the category with category_id = 1.
SELECT product_name, category_id
FROM products
WHERE NOT category_id = 1;

-- Find products in categories 1, 4, and 5 using IN.
SELECT product_name, category_id
FROM products
WHERE category_id IN (1, 4, 5);

-- Find customers from Austin, Chicago, and Denver using IN.
SELECT first_name, last_name, city
FROM users
WHERE city IN ('Austin', 'Chicago', 'Denver');

-- Find products priced from 30 to 100, inclusive, using BETWEEN.
SELECT product_name, price
FROM products
WHERE price BETWEEN 30 AND 100;

-- Find orders with an order_id from 3 to 6, inclusive.
SELECT order_id
FROM orders
WHERE order_id BETWEEN 3 AND 6;

-- Find products whose names begin with the letter S.
SELECT product_name
FROM products
WHERE product_name LIKE 'S%';

-- Find customers whose last names end in s.
SELECT last_name
FROM users
WHERE last_name LIKE '%s';

-- Find products whose names contain “Python” using ILIKE.
SELECT product_name
FROM products
WHERE product_name ILIKE '%Python%';

-- Find customers whose first names contain the letter a (case-insensitive).
SELECT first_name
FROM users
WHERE first_name ILIKE '%a%';

-- Display all products, sorted by price from cheapest to most expensive.
SELECT product_name, price
FROM products
ORDER BY price ASC;

-- Display all products, sorted by price from most expensive to cheapest.
SELECT product_name, price
FROM products
ORDER BY price DESC;

-- Display the 3 most expensive products.
SELECT product_name, price
FROM products
ORDER BY price DESC
LIMIT 3;

-- Display the 3 cheapest products.
SELECT product_name, price
FROM products
ORDER BY price ASC
LIMIT 3;

-- Display customers in alphabetical order by last name.
SELECT  first_name, last_name
FROM users
ORDER BY last_name ASC;

-- Retrieve the 4 cheapest products, skipping the very cheapest one.
SELECT product_name, price
FROM products
ORDER BY price ASC
LIMIT 4 OFFSET 1;

-- Retrieve 3 products starting from the 4th cheapest (sorted from lowest to highest price).
SELECT product_name, price
FROM products
ORDER BY price ASC
LIMIT 3 OFFSET 3;

-- Get a list of all unique customer cities.
SELECT DISTINCT city
FROM users;

-- Get a list of unique order statuses.
SELECT DISTINCT status
FROM orders;

-- Retrieve unique category IDs of products currently present in the products table.
SELECT DISTINCT category_id
FROM products;

-- Find all users who do not have a phone number.
SELECT first_name, last_name, phone
FROM users
WHERE phone IS NULL;

-- Find all users who have a phone number.
SELECT first_name, last_name, phone
FROM users
WHERE phone IS NOT NULL;

-- Print the first name, last name, and phone number of all users.
-- If there is no phone number, display “No phone” instead of NULL.
SELECT first_name, last_name,
COALESCE(phone, 'No phone') AS phone
FROM users;

-- Find all products for which the quantity in stock is greater than 20 and the price is not NULL.
SELECT product_name, stock_quantity, price
FROM products
WHERE stock_quantity > 20
AND price IS NOT NULL;

-- Display the username and city, and replace any missing city with “Unknown city.”
SELECT first_name, last_name,
COALESCE(city, 'Unknown city') AS city
FROM users;

-- Find all items priced between 30 and 100, inclusive. Print the name, price, and quantity in stock. Sort them from most expensive to least expensive.
SELECT product_name, stock_quantity, price
FROM products
WHERE price BETWEEN 30 AND 100
ORDER BY price DESC;

-- Find all items whose names contain the word “Python” or “SQL.” Print the name and price.
SELECT product_name, price
FROM products
WHERE product_name ILIKE '%Python%'
OR product_name ILIKE '%SQL%';

-- Print the 3 most expensive products that have more than 10 units in stock.
SELECT product_name, stock_quantity, price
FROM products
WHERE stock_quantity > 10
ORDER BY price DESC
LIMIT 3;

-- Find all users who live in Seattle, Denver, or Boston. Print their first name, last name, and city. Sort by last name in alphabetical order.
SELECT first_name, last_name, city
FROM users
WHERE city IN ('Seattle', 'Denver', 'Boston')
ORDER BY last_name ASC;

-- Print all orders with a status of “paid” or “shipped.” Sort by order date from newest to oldest.
SELECT order_id, order_date, status
FROM orders
WHERE status IN ('paid', 'shipped')
ORDER BY order_date DESC;

-- Find products whose price is less than 50 but whose stock quantity is greater than 20. Print the name, price, and stock_quantity.
SELECT product_name, stock_quantity, price
FROM products
WHERE price < 50 AND stock_quantity > 20;

-- Print the unique order statuses in alphabetical order.
SELECT DISTINCT status
FROM orders
ORDER BY status ASC;

-- Print the 5 products starting with the third cheapest (sorted from cheapest to most expensive).
SELECT product_name, price
FROM products
ORDER BY price ASC
LIMIT 5 OFFSET 2;