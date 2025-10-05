CREATE DATABASE mini_mart 
WITH OWNER = altschool_db_user;

CREATE TABLE customers (
	customer_id SERIAL PRIMARY KEY,
	name VARCHAR(30),
	email VARCHAR(20),
	join_date DATE DEFAULT CURRENT_DATE
	);

CREATE TABLE products (
	product_id SERIAL PRIMARY KEY,
	product_name VARCHAR(30),
	category VARCHAR(20),
	price INT
	);

CREATE TABLE orders (
	order_id SERIAL PRIMARY KEY,
	customer_id INT REFERENCES customers(customer_id),
	product_id INT REFERENCES products(product_id),
	quantity INT,
	order_date DATE DEFAULT CURRENT_DATE
);
	
