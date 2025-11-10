CREATE TABLE Products( 
    product_id SERIAL PRIMARY KEY, 
    product_name VARCHAR(100), 
    category VARCHAR(50), 
    price DECIMAL(10,2) 
);

INSERT INTO Products( product_name, category, price) 
VALUES 
    ('Mouse', 'Electronics', 25.00), 
    ('Desk Chair', 'Furniture', 120.00), 
    ('Keyboard', 'Electronics', 45.99), 
    ('Monitor', 'Electronics', 88.56), 
    ('Laptop', 'Electronics', 205.63),
    ('Notebooks', 'Stationary', 15.83);

CREATE TABLE Sales( 
    product_id INT PRIMARY KEY, 
    quantity_sold INT, 
    sale_date DATE, 
    total_price DECIMAL(10,2) 
);

SELECT * 
FROM Products; 

SELECT product_name,price 
FROM products;

SELECT product_id AS id, category AS type 
FROM Products 
LIMIT 3;

SELECT * FROM Sales 
LIMIT 2;

INSERT INTO Sales (product_id, quantity_sold, sale_date, total_price) 
VALUES 
    (1, 10, '2025-10-15', 10 * 25.00), 
    (2, 5, '2025-10-18', 5 * 120.00), 
    (3, 8, '2025-10-20', 8 * 45.99), 
    (4, 6, '2025-10-25', 6 * 88.56), 
    (5, 3, '2025-11-01', 3 * 205.63);

SELECT * FROM Sales 
WHERE total_price > 100;

SELECT * 
FROM Products 
WHERE category IN ( 
    SELECT category 
    FROM Products 
    GROUP by category 
    HAVING COUNT(*) > 1 
)
ORDER BY category, product_name


SELECT COUNT(*) 
FROM Products;

SELECT SUM(total_price) AS total_sales 
FROM Sales;

SELECT * 
FROM Products;

SELECT ROUND(AVG(price), 2) 
AS average_price 
FROM Products;