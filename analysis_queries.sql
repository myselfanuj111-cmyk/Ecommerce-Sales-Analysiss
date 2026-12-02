-- Ecommerce Sales Analysis | MySQL 8+
-- Dataset: 1,500 fictional ecommerce transactions, India, 2025
CREATE DATABASE IF NOT EXISTS ecommerce_projects;
USE ecommerce_projects;

-- If the table is not already created, import ecommerce_sales.csv using
-- MySQL Workbench Table Data Import Wizard. The expected columns are:
-- order_id, order_date, customer, city, state, category, product,
-- quantity, unit_price, discount_pct, sales, cost, profit,
-- payment_mode, order_status

-- 1. Data validation
SELECT COUNT(*) AS total_records,
       COUNT(DISTINCT order_id) AS unique_orders
FROM ecommerce_sales;

-- 2. Overall business KPIs
SELECT ROUND(SUM(sales),2) AS total_revenue,
       ROUND(SUM(cost),2) AS total_cost,
       ROUND(SUM(profit),2) AS total_profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_pct
FROM ecommerce_sales;

-- 3. Monthly sales and profit trend
SELECT MONTH(order_date) AS month_number,
       MONTHNAME(order_date) AS month_name,
       COUNT(*) AS orders,
       ROUND(SUM(sales),2) AS revenue,
       ROUND(SUM(profit),2) AS profit
FROM ecommerce_sales
GROUP BY MONTH(order_date), MONTHNAME(order_date)
ORDER BY month_number;

-- 4. Category performance
SELECT category, COUNT(*) AS orders, SUM(quantity) AS units_sold,
       ROUND(SUM(sales),2) AS revenue,
       ROUND(SUM(profit),2) AS profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_pct
FROM ecommerce_sales
GROUP BY category
ORDER BY revenue DESC;

-- 5. Product performance
SELECT product, SUM(quantity) AS units_sold,
       ROUND(SUM(sales),2) AS revenue,
       ROUND(SUM(profit),2) AS profit
FROM ecommerce_sales
GROUP BY product
ORDER BY revenue DESC;

-- 6. Order status analysis
SELECT order_status, COUNT(*) AS total_orders,
       ROUND(COUNT(*)*100.0/(SELECT COUNT(*) FROM ecommerce_sales),2) AS percentage
FROM ecommerce_sales
GROUP BY order_status
ORDER BY total_orders DESC;

-- 7. City performance
SELECT city, COUNT(*) AS total_orders,
       ROUND(SUM(sales),2) AS revenue,
       ROUND(SUM(profit),2) AS profit,
       ROUND(SUM(profit)/SUM(sales)*100,2) AS profit_margin_pct
FROM ecommerce_sales
GROUP BY city
ORDER BY revenue DESC;

-- 8. City groups filtered using HAVING
SELECT city, ROUND(SUM(sales),2) AS revenue
FROM ecommerce_sales
GROUP BY city
HAVING SUM(sales) > 3000000
ORDER BY revenue DESC;

-- 9. Payment mode analysis
SELECT payment_mode, COUNT(*) AS orders,
       ROUND(SUM(sales),2) AS revenue,
       ROUND(SUM(profit),2) AS profit
FROM ecommerce_sales
GROUP BY payment_mode
ORDER BY revenue DESC;

-- 10. Top 10 customers by revenue
SELECT customer, COUNT(*) AS orders,
       ROUND(SUM(sales),2) AS revenue
FROM ecommerce_sales
GROUP BY customer
ORDER BY revenue DESC
LIMIT 10;

-- 11. Top 10 products by units sold
SELECT product, SUM(quantity) AS units_sold
FROM ecommerce_sales
GROUP BY product
ORDER BY units_sold DESC
LIMIT 10;

-- 12. Data quality checks
SELECT COUNT(*) AS null_order_ids FROM ecommerce_sales WHERE order_id IS NULL;
SELECT COUNT(*) AS duplicate_order_ids
FROM (SELECT order_id FROM ecommerce_sales GROUP BY order_id HAVING COUNT(*) > 1) d;
