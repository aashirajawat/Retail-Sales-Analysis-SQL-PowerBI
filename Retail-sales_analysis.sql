

-- =====================================================
-- 1. TABLE CREATION
-- =====================================================

CREATE TABLE superstore (
    row_id INT,
    order_id VARCHAR(20),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(20),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(50),
    product_id VARCHAR(50),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name TEXT,
    sales NUMERIC(10,2),
    quantity INT,
    discount NUMERIC(5,2),
    profit NUMERIC(10,2)
);


-- =====================================================
-- 2. DATASET OVERVIEW
-- =====================================================

-- Display all records
SELECT *
FROM superstore;

-- Display first 10 records
SELECT *
FROM superstore
LIMIT 10;

-- Total number of rows
SELECT COUNT(*) AS total_rows
FROM superstore;

-- Total number of columns
SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_name = 'superstore';

-- Check column names and data types
SELECT
    column_name,
    data_type
FROM information_schema.columns
WHERE table_name = 'superstore';


-- =====================================================
-- 3. DATA QUALITY CHECKS
-- =====================================================

-- Check missing values in important columns
SELECT
    COUNT(*) FILTER (WHERE row_id IS NULL) AS missing_row_id,
    COUNT(*) FILTER (WHERE order_id IS NULL) AS missing_order_id,
    COUNT(*) FILTER (WHERE order_date IS NULL) AS missing_order_date,
    COUNT(*) FILTER (WHERE ship_date IS NULL) AS missing_ship_date,
    COUNT(*) FILTER (WHERE sales IS NULL) AS missing_sales,
    COUNT(*) FILTER (WHERE profit IS NULL) AS missing_profit
FROM superstore;

-- Check duplicate order IDs
SELECT
    order_id,
    COUNT(*) AS duplicate_count
FROM superstore
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Check completely duplicated records
SELECT
    *,
    COUNT(*) AS duplicate_count
FROM superstore
GROUP BY
    row_id, order_id, order_date, ship_date,
    ship_mode, customer_id, customer_name,
    segment, country, city, state,
    postal_code, region, product_id,
    category, sub_category, product_name,
    sales, quantity, discount, profit
HAVING COUNT(*) > 1;

-- Check distinct countries
SELECT DISTINCT country
FROM superstore;


-- =====================================================
-- 4. COLUMN CLEANUP
-- =====================================================

-- Remove unnecessary columns
ALTER TABLE superstore
DROP COLUMN row_id;

ALTER TABLE superstore
DROP COLUMN postal_code;


-- =====================================================
-- 5. KEY BUSINESS KPIs
-- =====================================================

-- Total orders
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore;

-- Total sales
SELECT
    SUM(sales) AS total_sales
FROM superstore;

-- Total profit
SELECT
    SUM(profit) AS total_profit
FROM superstore;

-- Total customers
SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM superstore;

-- Average order value
SELECT
    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM superstore;

-- Average profit per order
SELECT
    ROUND(
        SUM(profit) / COUNT(DISTINCT order_id),
        2
    ) AS avg_profit_per_order
FROM superstore;

-- Overall profit margin
SELECT
    ROUND(
        (SUM(profit) / SUM(sales)) * 100,
        2
    ) AS profit_margin
FROM superstore;


-- =====================================================
-- 6. REGIONAL ANALYSIS
-- =====================================================

-- Sales by region
SELECT
    region,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- Profit by region
SELECT
    region,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;


-- =====================================================
-- 7. CATEGORY AND SUBCATEGORY ANALYSIS
-- =====================================================

-- Sales by category
SELECT
    category,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;

-- Profit by category
SELECT
    category,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;

-- Sales by subcategory
SELECT
    sub_category,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY sub_category
ORDER BY total_sales DESC;

-- Average discount by category
SELECT
    category,
    ROUND(AVG(discount), 2) AS avg_discount
FROM superstore
GROUP BY category
ORDER BY avg_discount DESC;


-- =====================================================
-- 8. PRODUCT ANALYSIS
-- =====================================================

-- Top 10 products by sales
SELECT
    product_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- Top 10 products by profit
SELECT
    product_name,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 10 products with the lowest profit
SELECT
    product_name,
    SUM(profit) AS total_loss
FROM superstore
GROUP BY product_name
ORDER BY total_loss ASC
LIMIT 10;


-- =====================================================
-- 9. TIME-BASED ANALYSIS
-- =====================================================

-- Monthly sales
SELECT
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY EXTRACT(MONTH FROM order_date)
ORDER BY month;

-- Monthly profit
SELECT
    EXTRACT(MONTH FROM order_date) AS month,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY EXTRACT(MONTH FROM order_date)
ORDER BY month;

-- Yearly sales
SELECT
    EXTRACT(YEAR FROM order_date) AS year,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY EXTRACT(YEAR FROM order_date)
ORDER BY year;

-- Quarterly sales
SELECT
    EXTRACT(QUARTER FROM order_date) AS quarter,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY EXTRACT(QUARTER FROM order_date)
ORDER BY quarter;


-- =====================================================
-- 10. CUSTOMER AND SEGMENT ANALYSIS
-- =====================================================

-- Sales and profit by customer segment
SELECT
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY segment
ORDER BY total_sales DESC;

-- Top 10 customers by sales
SELECT
    customer_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_name
ORDER BY total_sales DESC
LIMIT 10;


-- =====================================================
-- 11. WINDOW FUNCTION ANALYSIS
-- =====================================================

-- Rank products by total sales
SELECT
    product_name,
    SUM(sales) AS total_sales,
    RANK() OVER (
        ORDER BY SUM(sales) DESC
    ) AS sales_rank
FROM superstore
GROUP BY product_name;

-- Dense rank products by total sales
SELECT
    product_name,
    SUM(sales) AS total_sales,
    DENSE_RANK() OVER (
        ORDER BY SUM(sales) DESC
    ) AS dense_rank
FROM superstore
GROUP BY product_name;

-- Top 5 products using a CTE
WITH product_sales AS (
    SELECT
        product_name,
        SUM(sales) AS total_sales,
        RANK() OVER (
            ORDER BY SUM(sales) DESC
        ) AS sales_rank
    FROM superstore
    GROUP BY product_name
)
SELECT *
FROM product_sales
WHERE sales_rank <= 5;


-- =====================================================
-- 12. CREATE VIEWS FOR POWER BI
-- =====================================================

-- Overall sales and business KPI summary
CREATE OR REPLACE VIEW vw_sales_summary AS
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    ROUND(
        SUM(sales) / COUNT(DISTINCT order_id),
        2
    ) AS avg_order_value,
    ROUND(
        (SUM(profit) / SUM(sales)) * 100,
        2
    ) AS profit_margin
FROM superstore;


-- Regional performance
CREATE OR REPLACE VIEW vw_region_performance AS
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit








