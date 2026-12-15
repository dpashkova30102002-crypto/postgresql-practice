CREATE DATABASE shop_db;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(250) NOT NULL UNIQUE,
    phone VARCHAR(50),
    city VARCHAR(100),
    birth_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
 );

   CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    stock_quantity INT NOT NULL DEFAULT 0
        CHECK (stock_quantity >= 0),
    price NUMERIC(10, 2) NOT NULL
        CHECK (price >= 0),
    category_id INT NOT NULL,
    FOREIGN KEY (category_id)
        REFERENCES categories(category_id)
 );

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL,
    order_date TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'pending'
        CHECK (status IN ('pending', 'paid', 'shipped', 'cancelled')),
    FOREIGN KEY (user_id)
        REFERENCES users(id)
 );

 CREATE TABLE order_items (
    order_items_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price_at_moment NUMERIC(10, 2) NOT NULL
        CHECK (price_at_moment >= 0),
    FOREIGN KEY (order_id)
        REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id)
        REFERENCES products(product_id),
    UNIQUE (order_id, product_id)
);