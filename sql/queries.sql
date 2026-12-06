SELECT *
FROM superstore
LIMIT 10;

SELECT SUM(Sales) AS total_revenue
FROM superstore;

SELECT
    Category,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Category
ORDER BY total_sales DESC;