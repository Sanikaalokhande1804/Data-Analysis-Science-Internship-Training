CREATE DATABASE Day9_SQL;
USE Day9_SQL;

CREATE TABLE customrs(
	customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    city VARCHAR(50),
    email VARCHAR(100)
);

RENAME TABLE customrs TO customers;

CREATE TABLE products(
	product_id INT PRIMARY KEY,
    product_name VARCHAR(50),
    category VARCHAR(50),
    price DECIMAL(10,2)
);

CREATE TABLE orders(
	order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    FOREIGN KEY (customer_id)
    REFERENCES customers(customer_id)
);

CREATE TABLE order_items(
	item_id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT,
    unit_price DECIMAL(10,2),
    FOREIGN KEY (order_id)
    REFERENCES orders(order_id),
    FOREIGN KEY (product_id)
    REFERENCES products(product_id)
    
);

SHOW TABLES;

SELECT * FROM customers;

SELECT * FROM products;

SELECT * FROM orders;

SELECT * FROM order_items;

#1. Practice INNER JOIN and LEFT JOIN. 
#INNER JOIN
SELECT 
	customers.customer_name,
    orders.order_id
FROM customers
INNER JOIN orders
ON customers.customer_id = orders.customer_id;

#LEFT JOIN
SELECT 
	customers.customer_name,
	orders.order_id
FROM customers
LEFT JOIN orders
ON customers.customer_id = orders.customer_id;

#2. Learn GROUP BY and HAVING. 
#GROUP BY
SELECT 
	city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city;

SELECT 
	customer_name,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_name;

SELECT 
	order_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_id;

#HAVING
SELECT 
	city,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
HAVING COUNT(*)>1;

SELECT 
	order_id,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_id
HAVING COUNT(*)>1;

SELECT 
	customer_name,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_name
HAVING COUNT(*);

#3. Use COUNT(), SUM(), AVG(), MIN(), and MAX().
#Aggregate functions
SELECT 
	COUNT(*) AS total_orders,
    SUM(quantity) AS total_quantity,
    AVG(unit_price) AS average_prace,
    MIN(unit_price) AS minimum_price,
    MAX(unit_price) AS maximum_price
FROM order_items;

#4. Practice CASE WHEN.
#CASE WHEN
SELECT
	product_name,
    price,
	CASE
		WHEN price >= 30000 THEN 'Expensive'
        WHEN price >= 10000 THEN 'Medium'
        ELSE 'Affordable'
	END AS price_category
FROM products;

#5. Learn basic subqueries and common table expressions.
#Subquery
SELECT 
	product_name,
    price
FROM products
WHERE price > (
	SELECT AVG(price)
    FROM products
);

#CTE (Common Table Expression)
WITH customer_sales AS(
	SELECT 
		o.customer_id,
		SUM(oi.quantity*oi.unit_price) AS total
    FROM orders o
    JOIN order_items oi
		ON o.order_id = oi.order_id
	GROUP BY o.customer_id
)

SELECT *
FROM customer_sales
WHERE total>30000;

#6. Calculate sales by product, customer, and month.
#1: Display customer names and their order details
SELECT 
	c.customer_name,
    o.order_id,
    o.order_date
FROM customers c
INNER JOIN orders o
ON c.customer_id = o.customer_id;

#2: Find customers who have not placed any orders
SELECT
	c.customer_id,
    c.customer_name
FROM customers c
LEFT JOIN orders o
ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

#3: Calculate total sales by product
SELECT
	p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM products p
INNER JOIN order_items oi
ON p.product_id = oi.product_id
GROUP BY p.product_name
ORDER BY total_sales DESC;

#4: Calculate total sales by customer
SELECT
	c.customer_name,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM customers c
JOIN orders o
	ON c.customer_id = o.customer_id
JOIN order_items oi
	ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_sales DESC;

#5: Calculate monthly sales
SELECT	
	DATE_FORMAT(o.order_date, '%Y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) ASmonthly_sales
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY DATE_FORMAT(o.order_date, '%Y-%m')
ORDER BY sales_month;

#6: Calculate order-wise sales and classify orders
SELECT 
	o.order_id,
    SUM(oi.quantity * oi.unit_price) AS order_total,
    CASE
		WHEN SUM(oi.quantity * oi.unit_price) >= 50000
			THEN 'High Value'
		WHEN SUM(oi.quantity * oi.unit_price) >= 20000
			THEN 'Medium Value'
		ELSE 'Low Value'
	END AS order_category
FROM orders o
JOIN order_items oi
ON o.order_id = oi.order_id
GROUP BY o.order_id;