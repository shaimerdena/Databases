-- SQL SCRIPT TO CREATE A DATABASE FOR AN ONLINE STORE --

-- 1. CREATING DATABASE --
CREATE DATABASE online_store;

-- CONNECT TO THE DATABASE --
\c online_store;

-- 2. CUSTOMERS TABLE --
CREATE TABLE Customers (
    customer_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    address TEXT
);

-- 3. CATEGORIES TABLE --
CREATE TABLE Categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL
);

-- 4. PRODUCTS TABLE --
CREATE TABLE Products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock_quantity INT NOT NULL,
    category_id INT REFERENCES Categories(category_id) ON DELETE SET NULL
);

-- 5. ORDERS TABLE --
CREATE TABLE Orders (
    order_id SERIAL PRIMARY KEY,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    customer_id INT REFERENCES Customers(customer_id) ON DELETE CASCADE,
    total_amount DECIMAL(10,2) NOT NULL
);

-- 6. ORDERITEMS TABLE --
CREATE TABLE OrderItems (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES Orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES Products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    price DECIMAL(10,2) NOT NULL
);