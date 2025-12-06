-- 1. Project Description

-- The project is about designing a database for an online retail store. 
-- The system will manage customers, products, orders, and deliveries in a structured way. 
-- The main purpose is to keep track of customer information, available products, customer orders, and their delivery details.

-- 2. 
-- Entities: Customer, Categories, Product, Order, Order_item

-- Attributes: 
    -- Customer: customer_id, name, email, phone, address
    -- Categories: category_id, category_name
    -- Product: product_id, name, price, stock_quantity
    -- Order: order_id, order_date, customer_id
    -- Order_Item: order_item_id, order_id, product_id, quantity, price

-- 3. Relationships and cardinality:
    -- Customers - Order -> 1:N
    -- Order - Order_Item -> 1:N
    -- Product - Order_Item -> 1:N
    -- Category - Product -> 1:N
