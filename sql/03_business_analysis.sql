-- Level 3: Business analysis

-- 1. Find the category with the highest revenue.
SELECT Category, SUM(Sales) AS total_revenue
FROM superstore
GROUP BY Category
ORDER BY total_revenue DESC
LIMIT 1;

-- 2. Find the region with the highest profit.
SELECT Region, SUM(Profit) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_profit DESC
LIMIT 1;

-- 3. Find the product with the lowest total Sales.
SELECT "Product Name", SUM(Sales) AS total_sales
FROM superstore
GROUP BY "Product Name"
ORDER BY total_sales ASC
LIMIT 1;

-- 4. Find the city with the lowest total Profit.
SELECT City, SUM(Profit) AS total_profit
FROM superstore
GROUP BY City
ORDER BY total_profit ASC
LIMIT 1;

-- 5. Calculate profit margin percentage by Category.
SELECT
    Category,
    SUM(Profit) AS total_profit,
    SUM(Sales) AS total_sales,
    ROUND(100.0 * SUM(Profit) / NULLIF(SUM(Sales), 0), 2) AS profit_margin_pct
FROM superstore
GROUP BY Category
ORDER BY profit_margin_pct DESC;

-- 6. Calculate each Category's percentage of total Sales.
WITH category_sales AS (
    SELECT Category, SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY Category
)
SELECT
    Category,
    total_sales,
    ROUND(100.0 * total_sales / NULLIF((SELECT SUM(Sales) FROM superstore), 0), 2)
        AS sales_percentage
FROM category_sales
ORDER BY sales_percentage DESC;

-- 7. Calculate average profit per order.
WITH order_profits AS (
    SELECT "Order ID", SUM(Profit) AS order_profit
    FROM superstore
    GROUP BY "Order ID"
)
SELECT AVG(order_profit) AS average_profit_per_order
FROM order_profits;

-- 8. Find the top 10 customers by Profit.
SELECT "Customer ID", "Customer Name", SUM(Profit) AS total_profit
FROM superstore
GROUP BY "Customer ID", "Customer Name"
ORDER BY total_profit DESC
LIMIT 10;

-- 9. Calculate total Sales by Year.
SELECT strftime('%Y', "Order Date") AS sales_year, SUM(Sales) AS total_sales
FROM superstore
GROUP BY sales_year
ORDER BY sales_year;

-- 10. Identify the calendar month with the highest Sales across all years.
WITH monthly_sales AS (
    SELECT
        strftime('%m', "Order Date") AS month_number,
        SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY month_number
)
SELECT
    CASE month_number
        WHEN '01' THEN 'January'
        WHEN '02' THEN 'February'
        WHEN '03' THEN 'March'
        WHEN '04' THEN 'April'
        WHEN '05' THEN 'May'
        WHEN '06' THEN 'June'
        WHEN '07' THEN 'July'
        WHEN '08' THEN 'August'
        WHEN '09' THEN 'September'
        WHEN '10' THEN 'October'
        WHEN '11' THEN 'November'
        WHEN '12' THEN 'December'
    END AS sales_month,
    total_sales
FROM monthly_sales
ORDER BY total_sales DESC
LIMIT 1;
