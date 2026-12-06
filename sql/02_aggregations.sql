-- Level 2: Aggregations and grouping

-- 1. Calculate total sales by Category.
SELECT Category, SUM(Sales) AS total_sales
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC;

-- 2. Calculate total profit by Region.
SELECT Region, SUM(Profit) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_profit DESC;

-- 3. Calculate total sales by City.
SELECT City, SUM(Sales) AS total_sales
FROM superstore
GROUP BY City
ORDER BY total_sales DESC;

-- 4. Count unique orders by Segment.
SELECT Segment, COUNT(DISTINCT "Order ID") AS order_count
FROM superstore
GROUP BY Segment
ORDER BY order_count DESC;

-- 5. Calculate average sales by Category.
SELECT Category, AVG(Sales) AS average_sales
FROM superstore
GROUP BY Category
ORDER BY average_sales DESC;

-- 6. Find the top 10 products by Sales.
SELECT "Product Name", SUM(Sales) AS total_sales
FROM superstore
GROUP BY "Product Name"
ORDER BY total_sales DESC
LIMIT 10;

-- 7. Find the top 10 cities by Sales.
SELECT City, SUM(Sales) AS total_sales
FROM superstore
GROUP BY City
ORDER BY total_sales DESC
LIMIT 10;

-- 8. Find the top 10 customers by total Sales.
SELECT "Customer Name", SUM(Sales) AS total_sales
FROM superstore
GROUP BY "Customer ID", "Customer Name"
ORDER BY total_sales DESC
LIMIT 10;

-- 9. Calculate total quantity sold by Category.
SELECT Category, SUM(Quantity) AS total_quantity
FROM superstore
GROUP BY Category
ORDER BY total_quantity DESC;

-- 10. Find categories with total Sales greater than 100,000.
SELECT Category, SUM(Sales) AS total_sales
FROM superstore
GROUP BY Category
HAVING SUM(Sales) > 100000
ORDER BY total_sales DESC;
