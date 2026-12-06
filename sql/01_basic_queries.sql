-- Level 1: Basic queries

-- 1. Display the first 10 rows.
SELECT *
FROM superstore
LIMIT 10;

-- 2. Calculate total revenue (Sales).
SELECT SUM(Sales) AS total_revenue
FROM superstore;

-- 3. Calculate total profit.
SELECT SUM(Profit) AS total_profit
FROM superstore;

-- 4. Calculate average sales per row.
SELECT AVG(Sales) AS average_sales
FROM superstore;

-- 5. Count the total number of rows.
SELECT COUNT(*) AS total_rows
FROM superstore;

-- 6. Count the number of unique orders.
SELECT COUNT(DISTINCT "Order ID") AS unique_orders
FROM superstore;

-- 7. Display all unique product categories.
SELECT DISTINCT Category
FROM superstore
ORDER BY Category;

-- 8. Display all unique regions.
SELECT DISTINCT Region
FROM superstore
ORDER BY Region;

-- 9. Find rows where Sales is greater than 500.
SELECT *
FROM superstore
WHERE Sales > 500
ORDER BY Sales DESC;

-- 10. Display all rows from the Technology category.
SELECT *
FROM superstore
WHERE Category = 'Technology';
