SELECT * FROM day8_sql.products;
INSERT INTO Products VALUES
(201, 'Laptop', 'Electronics', 55000),
(202, 'Mouse', 'Electronics', 800),
(203, 'Keyboard', 'Electronics', 1500),
(204, 'Chair', 'Furniture', 4500),
(205, 'Table', 'Furniture', 7000);
SELECT * FROM products;
SELECT * FROM products
WHERE Price > 1000;

SELECT * FROM products
ORDER BY Price DESC;

SELECT Product_Name,
	Price AS Product_Price
FROM Products;

SELECT * FROM Products
WHERE Price BETWEEN 1000 AND 10000;