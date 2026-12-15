INSERT INTO users (first_name, last_name, email, phone, city, birth_date)
VALUES
    ('Liam', 'Carter', 'liam.carter88@example.com', '12345', 'Austin', '1988-03-14'),
    ('Sophia', 'Bennett', 'sophia.bennett@example.com', '13245', 'Seattle', '1994-08-25'),
    ('Noah', 'Hayes', 'noah.hayes91@example.com', '14325', 'Chicago', '1991-12-03'),
    ('Emma', 'Mitchell', 'emma.mitchell@example.com', '15234', 'Boston', '2005-06-19'),
    ('Ethan', 'Brooks', 'ethan.brooks@example.com', '11234', 'Denver', '2000-10-09')
RETURNING id, first_name, last_name, email;

INSERT INTO categories (category_name, description)
VALUES
    ('Electronics', 'Electronic devices and gadgets'),
    ('Clothing', 'Clothes for everyday use'),
    ('Home & Kitchen', 'Products for home and kitchen'),
    ('Books', 'Books and educational materials'),
    ('Accessories', 'Accessories for everyday use')
RETURNING *;

INSERT INTO products (product_name, stock_quantity, price, category_id)
VALUES
    ('Laptop', '15', '899.99', '1'),
    ('Smartphone', '25', '599.99', '1'),
    ('Headphones', '40', '79.99', '1'),
    ('T-Shirt', '50', '19.99', '2'),
    ('Jeans', '30', '49.99', '2'),
    ('Coffee Maker', '12', '89.50', '3'),
    ('Blender', '18', '45.00', '3'),
    ('Python Programming', '20', '35.99', '4'),
    ('SQL for Beginners', '15', '29.99', '4'),
    ('Backpack', '35', '39.99', '5')
RETURNING *;

INSERT INTO orders (user_id, status)
VALUES
    (1, 'paid'),
    (3, 'pending'),
    (3, 'paid'),
    (4, 'shipped'),
    (2, 'cancelled'),
    (5, 'pending'),
    (1, 'shipped'),
    (4, 'cancelled')
RETURNING *;

INSERT INTO order_items (order_id, product_id, quantity, price_at_moment)
VALUES
    (1, 3, 2, '79.99'),
    (1, 1, 3, '899.99'),
    (2, 6, 3, '89.50'),
    (3, 1, 1, '899.99'),
    (3, 10, 3, '39.99'),
    (3, 7, 2, '45.00'),
    (4, 4, 2, '19.99'),
    (5, 8, 2, '35.99'),
    (5, 9, 3, '29.99'),
    (6, 7, 1, '45.00'),
    (6, 10, 3, '39.99'),
    (7, 2, 2, '599.99'),
    (7, 5, 2, '49.99'),
    (8, 5, 2, '49.99'),
    (8, 6, 1, '89.50')
RETURNING *;