# Superstore Sales SQL Analysis

## Project Overview
This project demonstrates an **end-to-end SQL analysis** of a Superstore sales dataset. It showcases how to use MySQL to import data, perform cleaning, filtering, aggregations, advanced queries, and export results to CSV. The analysis provides **business insights** such as top-selling products, loss-making items, regional and category sales, and profit margins.

---

## Dataset
The dataset contains retail sales transactions with the following columns:

- `order_id` – Unique order identifier  
- `order_date`, `ship_date` – Dates of order and shipment  
- `customer` – Customer name  
- `manufactory` – Product manufacturer  
- `product_name` – Name of product  
- `segment` – Customer segment  
- `category`, `subcategory` – Product classification  
- `region`, `city`, `state`, `country`, `zip` – Geographic details  
- `discount`, `profit`, `quantity`, `sales` – Numeric metrics  
- `profit_margin` – Profit percentage  

---

## Project Workflow

### 1. Database & Table Creation
- Created a new database `superstore_db` and table `superstore_sales` with appropriate data types.  
- Verified the structure using `DESCRIBE superstore_sales`.

### 2. Data Import
- Imported CSV data into MySQL using Workbench Import Wizard.  
- Verified record counts and sample data.

### 3. Data Verification
- Checked for NULL values and ensured data integrity:  
```sql
SELECT COUNT(*) AS null_sales FROM superstore_sales WHERE sales IS NULL;

```

**Result:** `0` → Clean dataset

---

## 4. Filtering & Sorting

* Identifies top-selling products in the **Technology** category.
* Results are sorted in descending order of sales.

```sql
SELECT product_name, sales, profit
FROM superstore_sales
WHERE category = 'Technology'
ORDER BY sales DESC;
```

---

## 5. Aggregation & GROUP BY

* Calculates total sales grouped by product category.
* Demonstrates use of aggregate functions like `SUM`.

```sql
SELECT category, SUM(sales) AS total_sales
FROM superstore_sales
GROUP BY category;
```

---

## 6. HAVING Clause

* Filters aggregated results.
* Displays only categories with total sales greater than 100,000.

```sql
SELECT category, SUM(sales) AS total_sales
FROM superstore_sales
GROUP BY category
HAVING SUM(sales) > 100000;
```

---

## 7. Pattern Search & Date Ranges

### Customer Name Pattern Search

* Finds customers whose names contain **"Smith"**.

```sql
SELECT customer, sales
FROM superstore_sales
WHERE customer LIKE '%Smith%';
```

### Monthly Sales Report

* Filters records within a specific date range.
* Generates total sales per order date.

```sql
SELECT order_date, SUM(sales)
FROM superstore_sales
WHERE STR_TO_DATE(order_date, '%Y-%m-%d')
BETWEEN '2021-01-01' AND '2021-01-31'
GROUP BY order_date;
```

---

## 8. Profitability Analysis

* Classifies products based on profit levels.
* Uses `CASE` statements for categorization.

```sql
SELECT product_name, sales, profit,
       CASE
           WHEN profit > 100 THEN 'High Profit'
           WHEN profit BETWEEN 0 AND 100 THEN 'Low Profit'
           ELSE 'Loss'
       END AS profit_category
FROM superstore_sales;
```

---

## 9. Time-Series Analysis

* Analyzes monthly sales trends.
* Extracts year and month from order dates.

```sql
SELECT YEAR(STR_TO_DATE(order_date,'%Y-%m-%d')) AS year,
       MONTH(STR_TO_DATE(order_date,'%Y-%m-%d')) AS month,
       SUM(sales) AS monthly_sales
FROM superstore_sales
GROUP BY year, month
ORDER BY year, month;
```

---

## 10. Subqueries

* Identifies products with sales higher than the overall average.

```sql
SELECT product_name, sales
FROM superstore_sales
WHERE sales > (SELECT AVG(sales) FROM superstore_sales);
```

---

## 11. Views & Indexing

### View Creation

* Creates a reusable summary view for category-level analysis.

```sql
CREATE VIEW category_summary AS
SELECT category,
       SUM(sales) AS total_sales,
       SUM(profit) AS total_profit
FROM superstore_sales
GROUP BY category;
```

### Indexing

* Improves performance for commonly filtered columns.

```sql
CREATE INDEX idx_category ON superstore_sales(category);
CREATE INDEX idx_order_date ON superstore_sales(order_date);
```

---

## 12. Export Results

* Exports category-wise sales summary to a CSV file.
* Uses MySQL secure export directory.

```sql
SELECT category, SUM(sales) AS total_sales
INTO OUTFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/sales_summary.csv'
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
FROM superstore_sales
GROUP BY category;
```

---

## Sample Output: Category-wise Sales Summary

| Category        | Total Sales |
| --------------- | ----------- |
| Furniture       | 741,999.98  |
| Office Supplies | 719,046.99  |
| Technology      | 836,154.10  |

---

## Key Learnings & Insights

* `WHERE` filters rows **before** aggregation.
* `HAVING` filters results **after** aggregation.
* `GROUP BY` summarizes data across categories or regions.
* `ORDER BY` improves readability of analysis outputs.
* Aggregate functions ignore `NULL` values.
* Advanced SQL features enable scalable analytics.

### Business Insights Extracted

* Top-selling products by category
* Loss-making product identification
* Regional and category-wise sales distribution
* Monthly sales and profitability trends

---

## Deliverables

* **SQL Script:** `queries_task3.sql`
* **CSV Export:** `sales_summary.csv`
* **Documentation:** `README.md`

---

## Tags / Topics

`SQL`, `MySQL`, `Data-Analysis`, `Superstore`, `Sales-Analysis`, `Advanced-SQL`, `Views`, `CSV-Export`
