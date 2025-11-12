-- Create tables (structure may vary slightly based on your data)
DROP TABLE IF EXISTS order_details;

CREATE TABLE order_details (
    order_id VARCHAR,
    amount NUMERIC,
    profit NUMERIC,
    quantity NUMERIC,
    category VARCHAR,
    sub_category VARCHAR
);



CREATE TABLE list_of_orders (
    order_id VARCHAR,
    order_date DATE,
    state VARCHAR,
    city VARCHAR,
    region VARCHAR
);

CREATE TABLE sales_target (
    month_of_order_date VARCHAR,
    category VARCHAR,
    target NUMERIC
);
SET datestyle = 'DMY';
-- Q1 Part 1 : Sales and Profitability Analysis
SET datestyle = 'DMY';

-- Q1 Part 1 : Sales and Profitability Analysis
-- To check column names in order_details
SELECT column_name 
FROM information_schema.columns 
WHERE table_name = 'order_details';

-- To check column names in list_of_orders
SELECT column_name 
FROM information_schema.columns 
WHERE table_name = 'list_of_orders';
-- Q1 Part 1 : Sales and Profitability Analysis
SELECT 
    od.category,
    SUM(od.amount) AS total_sales,
    SUM(od.profit) AS total_profit,
    ROUND(AVG(od.profit), 2) AS avg_profit_per_order,
    ROUND((SUM(od.profit) / SUM(od.amount)) * 100, 2) AS profit_margin_percent
FROM order_details od
JOIN list_of_orders lo
      ON od.order_id = lo.order_id
GROUP BY od.category
ORDER BY profit_margin_percent DESC;

SELECT column_name
FROM information_schema.columns
WHERE table_name = 'sales_target';


-- Q1 Part 2 : Target Achievement for Furniture
SELECT
    month_of_order_date,
    category,
    target,
    ROUND(
        ((target - LAG(target) OVER (ORDER BY month_of_order_date))
          / LAG(target) OVER (ORDER BY month_of_order_date)) * 100, 2
    ) AS percent_change_target
FROM sales_target
WHERE category = 'Furniture';

-- Q1 Part 3 : Regional Performance Insights
SELECT 
    lo.state,
    COUNT(lo.order_id) AS order_count,
    SUM(od.amount) AS total_sales,
    ROUND(AVG(od.profit), 2) AS avg_profit
FROM list_of_orders lo
JOIN order_details od
      ON lo.order_id = od.order_id
GROUP BY lo.state
ORDER BY order_count DESC
LIMIT 5;


