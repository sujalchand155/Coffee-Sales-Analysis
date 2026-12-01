-- ============================================================================
-- PROJECT: COFFEE SALES ANALYSIS
-- Database: PostgreSQL
-- Description: Exploratory and business performance SQL analysis covering
--              revenue KPIs, product rankings, temporal trends, and dayparts.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1. Overall Sales Performance
-- Business Question: What is the total number of transactions, total revenue,
--                    average transaction value, highest and lowest transaction value?
-- Purpose: To understand the overall performance of the coffee shop using key metrics.
-- ----------------------------------------------------------------------------
SELECT
    COUNT(*) AS total_transactions,
    ROUND(SUM(money)::numeric, 2) AS total_revenue,
    ROUND(AVG(money)::numeric, 2) AS average_transaction_value,
    MAX(money) AS highest_transaction,
    MIN(money) AS lowest_transaction
FROM coffee;


-- ----------------------------------------------------------------------------
-- 2. Revenue by Coffee Product
-- Business Question: Which coffee products generate the highest and lowest revenue?
-- Purpose: To identify the revenue contribution and sales performance of each product.
-- ----------------------------------------------------------------------------
SELECT
    coffee_name,
    COUNT(*) AS total_orders,
    ROUND(SUM(money)::numeric, 2) AS total_revenue,
    ROUND(AVG(money)::numeric, 2) AS average_price
FROM coffee
GROUP BY coffee_name
ORDER BY total_revenue DESC;


-- ----------------------------------------------------------------------------
-- 3. Order Volume by Coffee Product
-- Business Question: Which coffee is ordered the most and the least?
-- Purpose: To identify the most and least popular products by transaction count.
-- ----------------------------------------------------------------------------
SELECT
    coffee_name,
    COUNT(*) AS total_orders
FROM coffee
GROUP BY coffee_name
ORDER BY total_orders DESC;


-- ----------------------------------------------------------------------------
-- 4. Percentage Revenue Contribution
-- Business Question: How much revenue does each coffee contribute to total revenue?
-- Purpose: To calculate the percentage contribution of each product to total revenue.
-- ----------------------------------------------------------------------------
SELECT
    coffee_name,
    ROUND(SUM(money)::numeric, 2) AS total_revenue,
    ROUND(
        (SUM(money) * 100.0 / (SELECT SUM(money) FROM coffee))::numeric,
        2
    ) AS revenue_percentage
FROM coffee
GROUP BY coffee_name
ORDER BY total_revenue DESC;


-- ----------------------------------------------------------------------------
-- 5. Sales Performance by Day of the Week
-- Business Question: Which day of the week generates the highest revenue?
-- Purpose: To compare sales performance across different weekdays.
-- ----------------------------------------------------------------------------
SELECT
    weekday,
    COUNT(*) AS total_orders,
    ROUND(SUM(money)::numeric, 2) AS total_revenue
FROM coffee
GROUP BY weekday, weekdaysort
ORDER BY weekdaysort;


-- ----------------------------------------------------------------------------
-- 6. Monthly Revenue & Order Trends
-- Business Question: Which month has the highest and lowest revenue?
-- Purpose: To analyse monthly sales trends and identify best/worst performing months.
-- ----------------------------------------------------------------------------
SELECT
    month_name,
    COUNT(*) AS total_orders,
    ROUND(SUM(money)::numeric, 2) AS total_revenue
FROM coffee
GROUP BY month_name, monthsort
ORDER BY monthsort;


-- ----------------------------------------------------------------------------
-- 7. Sales Patterns Across Time of Day
-- Business Question: What are the sales patterns across Morning, Afternoon, and Night?
-- Purpose: To understand how sales are distributed across different dayparts.
-- ----------------------------------------------------------------------------
SELECT
    time_of_day,
    COUNT(*) AS total_orders,
    ROUND(SUM(money)::numeric, 2) AS total_revenue
FROM coffee
GROUP BY time_of_day
ORDER BY total_revenue DESC;


-- ----------------------------------------------------------------------------
-- 8. Most and Least Popular Coffee by Month (CTEs & RANK Window Function)
-- Business Question: Which coffee is the most and least popular in each month?
-- Purpose: To identify best-selling and least-selling products within each month.
-- ----------------------------------------------------------------------------
WITH monthly_coffee_sales AS (
    SELECT
        month_name,
        monthsort,
        coffee_name,
        COUNT(*) AS total_orders
    FROM coffee
    GROUP BY month_name, monthsort, coffee_name
),
ranked_coffee AS (
    SELECT
        month_name,
        monthsort,
        coffee_name,
        total_orders,
        RANK() OVER (
            PARTITION BY monthsort
            ORDER BY total_orders DESC
        ) AS highest_rank,
        RANK() OVER (
            PARTITION BY monthsort
            ORDER BY total_orders ASC
        ) AS lowest_rank
    FROM monthly_coffee_sales
)
SELECT
    month_name,
    coffee_name,
    total_orders,
    highest_rank,
    lowest_rank
FROM ranked_coffee
WHERE highest_rank = 1 OR lowest_rank = 1
ORDER BY monthsort;


-- ----------------------------------------------------------------------------
-- 9. Peak Business Hours
-- Business Question: Which hour of the day has the highest number of orders?
-- Purpose: To identify peak business hours and hours with lowest customer activity.
-- ----------------------------------------------------------------------------
SELECT
    hour_of_day,
    COUNT(*) AS total_orders,
    ROUND(SUM(money)::numeric, 2) AS total_revenue
FROM coffee
GROUP BY hour_of_day
ORDER BY total_orders DESC;


-- ----------------------------------------------------------------------------
-- 10. Average Daily Orders per Weekday (Subquery & Aggregation)
-- Business Question: What is the average number of orders per day for each weekday?
-- Purpose: To compare average daily transaction volume rather than cumulative totals.
-- ----------------------------------------------------------------------------
SELECT
    weekday,
    COUNT(*) AS number_of_days,
    ROUND(AVG(daily_orders)::numeric, 2) AS average_daily_orders
FROM (
    SELECT
        date,
        weekday,
        COUNT(*) AS daily_orders
    FROM coffee
    GROUP BY date, weekday
) AS daily_sales
GROUP BY weekday
ORDER BY average_daily_orders DESC;


-- ----------------------------------------------------------------------------
-- 11. Month-over-Month Revenue Comparison (CTE & LAG Window Function)
-- Business Question: How has revenue changed compared to the previous month?
-- Purpose: To compare each month's revenue with the prior month and track MoM variance.
-- ----------------------------------------------------------------------------
WITH monthly_sales AS (
    SELECT
        month_name,
        monthsort,
        SUM(money) AS total_revenue
    FROM coffee
    GROUP BY month_name, monthsort
),
monthly_comparison AS (
    SELECT
        month_name,
        monthsort,
        total_revenue,
        LAG(total_revenue) OVER (
            ORDER BY monthsort
        ) AS previous_month_revenue
    FROM monthly_sales
)
SELECT
    month_name,
    ROUND(total_revenue::numeric, 2) AS total_revenue,
    ROUND(previous_month_revenue::numeric, 2) AS previous_month_revenue,
    ROUND(
        (total_revenue - previous_month_revenue)::numeric,
        2
    ) AS revenue_difference
FROM monthly_comparison
ORDER BY monthsort;


-- ----------------------------------------------------------------------------
-- 12. Weekday vs. Weekend Sales Comparison (CASE Statement)
-- Business Question: How do weekday sales compare with weekend sales?
-- Purpose: To compare overall sales volume, revenue, and AOV between weekdays and weekends.
-- ----------------------------------------------------------------------------
SELECT
    CASE
        WHEN weekday IN ('Sat', 'Sun') THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(*) AS total_orders,
    ROUND(SUM(money)::numeric, 2) AS total_revenue,
    ROUND(AVG(money)::numeric, 2) AS average_transaction_value
FROM coffee
GROUP BY day_type
ORDER BY total_revenue DESC;


-- ----------------------------------------------------------------------------
-- 13. Category Performance: Coffee vs. Hot Chocolate
-- Business Question: How do Coffee and Hot Chocolate categories compare in sales?
-- Purpose: To compare order volume, revenue, and average pricing across drink categories.
-- ----------------------------------------------------------------------------
SELECT
    drink_category,
    COUNT(*) AS total_orders,
    ROUND(SUM(money)::numeric, 2) AS total_revenue,
    ROUND(AVG(money)::numeric, 2) AS average_price
FROM coffee
GROUP BY drink_category
ORDER BY total_revenue DESC;


-- ----------------------------------------------------------------------------
-- 14. Top 3 Best-Selling Coffee Products
-- Business Question: What are the top 3 best-selling coffee products?
-- Purpose: To identify the three most popular products based on order volume.
-- ----------------------------------------------------------------------------
SELECT
    coffee_name,
    COUNT(*) AS total_orders,
    ROUND(SUM(money)::numeric, 2) AS total_revenue
FROM coffee
GROUP BY coffee_name
ORDER BY total_orders DESC
LIMIT 3;


-- ----------------------------------------------------------------------------
-- 15. Price Range Analysis by Coffee Product
-- Business Question: What are the average, minimum, and maximum transaction prices
--                    for each coffee?
-- Purpose: To compare average pricing and price ranges across different products.
-- ----------------------------------------------------------------------------
SELECT
    coffee_name,
    ROUND(AVG(money)::numeric, 2) AS average_price,
    ROUND(MIN(money)::numeric, 2) AS minimum_price,
    ROUND(MAX(money)::numeric, 2) AS maximum_price
FROM coffee
GROUP BY coffee_name
ORDER BY average_price DESC;
