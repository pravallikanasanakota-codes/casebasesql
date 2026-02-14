-- ============================================
--  Case-Based SQL Analytics
-- ============================================

--  Create Database
CREATE DATABASE sales_analytics;
USE sales_analytics;

-- ============================================
-- Create Tables
-- ============================================

-- Customers Table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    city VARCHAR(50),
    signup_date DATE
);

-- Products Table
CREATE TABLE products (
    product_id INT PRIMARY KEY AUTO_INCREMENT,
    product_name VARCHAR(100),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

-- Orders Table
CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT,
    product_id INT,
    order_date DATE,
    quantity INT,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
);

-- ============================================
--  Insert Sample Data
-- ============================================

-- Insert Customers
INSERT INTO customers (name, email, city, signup_date) VALUES
('Ravi Kumar', 'ravi@gmail.com', 'Hyderabad', '2024-01-10'),
('Anita Sharma', 'anita@gmail.com', 'Delhi', '2024-02-15'),
('Suresh Rao', 'suresh@gmail.com', 'Bangalore', '2024-03-20'),
('Priya Singh', 'priya@gmail.com', 'Mumbai', '2024-04-25'),
('Kiran Patel', 'kiran@gmail.com', 'Chennai', '2024-05-05');

-- Insert Products
INSERT INTO products (product_name, category, price) VALUES
('Laptop', 'Electronics', 60000),
('Mobile', 'Electronics', 20000),
('Headphones', 'Accessories', 2000),
('Keyboard', 'Accessories', 1500),
('Monitor', 'Electronics', 12000);

-- Insert Orders
INSERT INTO orders (customer_id, product_id, order_date, quantity, total_amount) VALUES
(1, 1, '2024-06-01', 1, 60000),
(2, 2, '2024-06-03', 2, 40000),
(1, 3, '2024-07-10', 1, 2000),
(3, 3, '2024-07-15', 3, 6000),
(4, 4, '2024-08-01', 1, 1500),
(5, 5, '2024-08-05', 2, 24000),
(2, 1, '2024-09-01', 1, 60000);

-- ============================================
--  BUSINESS ANALYTICS QUERIES
-- ============================================

--  Top-Selling Products
SELECT p.product_name,
       SUM(o.quantity) AS total_quantity_sold
FROM orders o
JOIN products p ON o.product_id = p.product_id
GROUP BY p.product_name
ORDER BY total_quantity_sold DESC;

--  Monthly Revenue Trend
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(total_amount) AS monthly_revenue
FROM orders
GROUP BY month
ORDER BY month;

--  Inactive Customers
SELECT c.customer_id, c.name
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

--  High-Value Customers (> 50000 total spending)
SELECT c.name,
       SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.name
HAVING SUM(o.total_amount) > 50000
ORDER BY total_spent DESC;

-- ============================================
--  Query Optimization
-- ============================================

CREATE INDEX idx_order_date ON orders(order_date);
CREATE INDEX idx_customer_id ON orders(customer_id);
