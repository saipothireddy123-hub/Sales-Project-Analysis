CREATE DATABASE Sales_project;
USE Sales_project;

CREATE TABLE customers (
customer_id VARCHAR(10),
customer_name VARCHAR(100),
gender VARCHAR(10),
age INT,
city VARCHAR(50),
state VARCHAR(50),
country VARCHAR(50),
signup_date DATE
);

CREATE TABLE products (
product_id VARCHAR(10),
product_name VARCHAR(100),
category VARCHAR(50),
price INT,
cost INT
);

CREATE TABLE orders (
order_id VARCHAR(10),
customer_id VARCHAR(10),
order_date DATE,
region VARCHAR(50),
channel VARCHAR(50)
);

CREATE TABLE order_details (
order_detail_id VARCHAR(10),
order_id VARCHAR(10),
product_id VARCHAR(10),
quantity INT,
sales_amount INT
);

-- 1. What is the total revenue generated

SELECT SUM(sales_amount) AS total_revenue
FROM order_details;

-- 2. What is the total number of orders placed

SELECT COUNT(DISTINCT order_id) AS total_orders
FROM orders;

-- 3. What is the average order value

SELECT SUM(sales_amount) / COUNT(DISTINCT order_id) AS avg_order_value
FROM order_details;

-- 4. What are the monthly sales trends

SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       SUM(sales_amount) AS monthly_sales
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY month
ORDER BY month;

-- 5. Which region generates the highest revenue

SELECT region, SUM(sales_amount) AS revenue
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY region
ORDER BY revenue DESC;

-- 6. Top 10 best-selling products

SELECT p.product_name,
       SUM(od.sales_amount) AS total_sales
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 7. Worst performing products

SELECT p.product_name,
       SUM(od.sales_amount) AS total_sales
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY p.product_name
ORDER BY total_sales ASC
LIMIT 10;

-- 8. Sales by category

SELECT category,
       SUM(od.sales_amount) AS total_sales
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY category;

-- 9. Most profitable products

SELECT product_name,
       SUM(sales_amount - cost * quantity) AS profit
FROM products p
JOIN order_details od ON p.product_id = od.product_id
GROUP BY product_name
ORDER BY profit DESC;

-- 10. Top 10 highest spending customers

SELECT c.customer_name,
       SUM(od.sales_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
JOIN order_details od ON o.order_id = od.order_id
GROUP BY c.customer_name
ORDER BY total_spent DESC
LIMIT 10;

-- 11. Total number of customers

SELECT COUNT(*) AS Total_customers FROM customers;

-- 12. Average customer spending

SELECT AVG(customer_total) AS Avg_customer_total
FROM (
    SELECT customer_id, SUM(sales_amount) AS customer_total
    FROM orders o
    JOIN order_details od ON o.order_id = od.order_id
    GROUP BY customer_id
) t;
-- 13.Customer distribution by region

SELECT region, COUNT(DISTINCT customer_id) AS Total_customers
FROM orders
GROUP BY region;

-- 14. Sales by channel

SELECT channel, SUM(sales_amount) AS Total_amount
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY channel;

-- 15. Peak sales days

SELECT order_date, SUM(sales_amount) AS total_sales
FROM orders o
JOIN order_details od ON o.order_id = od.order_id
GROUP BY order_date
ORDER BY total_sales
LIMIT 10;





















