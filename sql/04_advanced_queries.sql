-- Level 4: Advanced SQL

-- 1. Calculate monthly Sales and Profit.
SELECT
    strftime('%Y-%m', "Order Date") AS sales_month,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY sales_month
ORDER BY sales_month;

-- 2. Calculate a running total of Sales over time, aggregated by day.
WITH daily_sales AS (
    SELECT date("Order Date") AS order_date, SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY date("Order Date")
)
SELECT
    order_date,
    total_sales,
    SUM(total_sales) OVER (
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total_sales
FROM daily_sales
ORDER BY order_date;

-- 3. Rank products by Sales within each Category; show the top 10 ranks.
WITH product_sales AS (
    SELECT Category, "Product Name", SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY Category, "Product Name"
),
ranked_products AS (
    SELECT
        Category,
        "Product Name",
        total_sales,
        RANK() OVER (
            PARTITION BY Category
            ORDER BY total_sales DESC
        ) AS sales_rank
    FROM product_sales
)
SELECT Category, "Product Name", total_sales, sales_rank
FROM ranked_products
WHERE sales_rank <= 10
ORDER BY Category, sales_rank, "Product Name";

-- 4. Find customers whose total Sales exceed the average customer total Sales.
WITH customer_sales AS (
    SELECT "Customer ID", "Customer Name", SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY "Customer ID", "Customer Name"
)
SELECT "Customer ID", "Customer Name", total_sales
FROM customer_sales
WHERE total_sales > (SELECT AVG(total_sales) FROM customer_sales)
ORDER BY total_sales DESC;

-- 5. Calculate each Region's percentage contribution to total Profit.
WITH region_profit AS (
    SELECT Region, SUM(Profit) AS total_profit
    FROM superstore
    GROUP BY Region
)
SELECT
    Region,
    total_profit,
    ROUND(
        100.0 * total_profit / NULLIF((SELECT SUM(Profit) FROM superstore), 0),
        2
    ) AS profit_percentage
FROM region_profit
ORDER BY profit_percentage DESC;

-- 6. Compare monthly Sales with the previous month.
WITH monthly_sales AS (
    SELECT strftime('%Y-%m', "Order Date") AS sales_month, SUM(Sales) AS total_sales
    FROM superstore
    GROUP BY sales_month
),
sales_with_previous_month AS (
    SELECT
        sales_month,
        total_sales,
        LAG(total_sales) OVER (ORDER BY sales_month) AS previous_month_sales
    FROM monthly_sales
)
SELECT
    sales_month,
    total_sales,
    previous_month_sales,
    total_sales - previous_month_sales AS sales_change
FROM sales_with_previous_month
ORDER BY sales_month;

-- 7. Find customers who placed more than 5 unique orders.
SELECT
    "Customer ID",
    "Customer Name",
    COUNT(DISTINCT "Order ID") AS unique_order_count
FROM superstore
GROUP BY "Customer ID", "Customer Name"
HAVING COUNT(DISTINCT "Order ID") > 5
ORDER BY unique_order_count DESC;

-- 8. Identify products with negative total Profit.
SELECT "Product Name", SUM(Profit) AS total_profit
FROM superstore
GROUP BY "Product Name"
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC;

-- 9. Calculate cumulative Sales over time within each Region.
WITH daily_region_sales AS (
    SELECT Region, date("Order Date") AS order_date, SUM(Sales) AS daily_sales
    FROM superstore
    GROUP BY Region, date("Order Date")
)
SELECT
    Region,
    order_date,
    daily_sales,
    SUM(daily_sales) OVER (
        PARTITION BY Region
        ORDER BY order_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cumulative_sales
FROM daily_region_sales
ORDER BY Region, order_date;

-- 10. Comprehensive business report by Category.
WITH category_metrics AS (
    SELECT
        Category,
        SUM(Sales) AS total_sales,
        SUM(Profit) AS total_profit,
        SUM(Quantity) AS total_quantity,
        COUNT(DISTINCT "Order ID") AS order_count
    FROM superstore
    GROUP BY Category
),
overall_totals AS (
    SELECT SUM(Sales) AS company_sales
    FROM superstore
)
SELECT
    category_metrics.Category,
    category_metrics.total_sales,
    category_metrics.total_profit,
    category_metrics.total_quantity,
    category_metrics.order_count,
    ROUND(
        100.0 * category_metrics.total_sales / NULLIF(overall_totals.company_sales, 0),
        2
    ) AS sales_percentage,
    ROUND(
        100.0 * category_metrics.total_profit / NULLIF(category_metrics.total_sales, 0),
        2
    ) AS profit_margin_percentage
FROM category_metrics
CROSS JOIN overall_totals
ORDER BY category_metrics.total_sales DESC;
