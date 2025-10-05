--  Select all the customers
SELECT *  
FROM customers;

-- Select all the products in the tolietries category
SELECT *
FROM products 
WHERE category = 'TOLIETRIES';

-- Select all the orders and order them by the latest to the oldest
SELECT *
FROM orders 
ORDER BY order_date DESC;

-- Get the count of order
SELECT COUNT(order_id)
FROM orders;

-- Get the total revenue generatd on each order
SELECT SUM(p.price * o.quantity) as order_revenue
FROM products p
JOIN orders o
ON p.product_id = o.product_id;

-- Get average product price
SELECT AVG(price) as average_product_price
FROM products;

-- Joins
SELECT * 
FROM orders o
INNER JOIN products p
ON o.product_id = p.product_id;

SELECT * 
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id;

SELECT *
FROM products p
LEFT JOIN orders o
ON p.product_id = o.product_id;
