-- ======================================================
-- Superstore Sales Analysis SQL Script
-- Author: Yogita Dokh
-- Description: End-to-end SQL analysis of Superstore dataset
-- ======================================================

-- 1. Create Database
CREATE DATABASE superstore_db;
USE superstore_db;

-- 2. Create Table
CREATE TABLE superstore_sales (
    order_id VARCHAR(20),
    order_date VARCHAR(20),
    ship_date VARCHAR(20),
    customer VARCHAR(100),
    manufactory VARCHAR(100),
    product_name TEXT,
    segment VARCHAR(30),
    category VARCHAR(30),
    subcategory VARCHAR(30),
    region VARCHAR(30),
    zip VARCHAR(10),
    city VARCHAR(50),
    state VARCHAR(50),
    country VARCHAR(50),
    discount DECIMAL(6,2),
    profit DECIMAL(10,2),
    quantity INT,
    sales DECIMAL(10,2),
    profit_margin VARCHAR(20)
);

-- 3. Data Verification
SELECT COUNT(*) AS total_records FROM superstore_sales;
SELECT * FROM superstore_sales LIMIT 5;

-- 4. Filtering and Sorting
-- Top products in 'Technology' category
SELECT product_name, sales, profit
FROM superstore_sales
WHERE category = 'Technology'
ORDER BY sales DESC;
-- Top product in 'Office Supplies' category
SELECT product_name, sales, profit
FROM superstore_sales
WHERE category = 'Office Supplies'
ORDER BY sales DESC;
-- Top product in 'Furniture' category
SELECT product_name, sales, profit
FROM superstore_sales
WHERE category = 'Furniture'
ORDER BY sales DESC;

-- 5. Aggregation by Region
SELECT region, SUM(sales) AS total_sales
FROM superstore_sales
GROUP BY region;

-- 6. Aggregation by Category with HAVING
SELECT category, SUM(sales) AS total_sales
FROM superstore_sales
GROUP BY category
HAVING SUM(sales) > 100000;

-- 7. Pattern Search (LIKE)
SELECT customer, sales
FROM superstore_sales
WHERE customer LIKE '%Smith%';

-- 8. Date Range Filter (BETWEEN)
SELECT order_date, SUM(sales) AS total_sales
FROM superstore_sales
WHERE STR_TO_DATE(order_date, '%Y-%m-%d') BETWEEN '2019-01-01' AND '2021-01-01'
GROUP BY order_date;

-- 9. Loss-Making Products
SELECT product_name, sales, profit
FROM superstore_sales
WHERE profit < 0
ORDER BY profit;

-- 10. Profit Margin by Category
SELECT category,
       ROUND(SUM(profit) / SUM(sales) * 100, 2) AS profit_margin_pct
FROM superstore_sales
GROUP BY category;

-- 11. Profit Classification using CASE
SELECT product_name,
       sales,
       profit,
       CASE
           WHEN profit > 100 THEN 'High Profit'
           WHEN profit BETWEEN 0 AND 100 THEN 'Low Profit'
           ELSE 'Loss'
       END AS profit_category
FROM superstore_sales;

-- 12. Monthly Sales Trend
SELECT
    YEAR(STR_TO_DATE(order_date,'%Y-%m-%d')) AS year,
    MONTH(STR_TO_DATE(order_date,'%Y-%m-%d')) AS month,
    SUM(sales) AS monthly_sales
FROM superstore_sales
GROUP BY year, month
ORDER BY year, month;

-- 13. Products Selling Above Average
SELECT product_name, sales
FROM superstore_sales
WHERE sales > (SELECT AVG(sales) FROM superstore_sales);

-- 14. Create View for Category Summary
CREATE VIEW category_summary AS
SELECT category,
       SUM(sales) AS total_sales,
       SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY category;

-- 15. View Data
SELECT * FROM category_summary;

-- 16. Indexing for Performance
CREATE INDEX idx_category ON superstore_sales(category);
CREATE INDEX idx_order_date ON superstore_sales(order_date);

-- 17. Data Quality Check
SELECT COUNT(*) AS null_sales
FROM superstore_sales
WHERE sales IS NULL;

-- 18. Table Structure
DESCRIBE superstore_sales;

-- 19. Export Category Sales to CSV
-- NOTE: File will be generated in MySQL secure folder
SELECT category, SUM(sales) AS total_sales
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales_summary.csv'
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
FROM superstore_sales
GROUP BY category;
