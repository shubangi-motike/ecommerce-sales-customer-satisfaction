
-- PROJECT: E-COMMERCE SALES PERFORMANCE & CUSTOMER SATISFACTION
-- FILE: 03_validate_clean_tables.sql
-- PURPOSE: Validate the newly created clean tables.


-- CHECK 1: VERIFY ORDER ROWS AND UNIQUE ORDER IDs
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT order_id) AS unique_orders
FROM orders_clean;
-- total_rows:   96470
-- unique_orders: 96470


-- CHECK 2: CHECK FOR MISSING PURCHASE DATES AND REVENUE
SELECT COUNT(*) AS missing_records
FROM orders_clean
WHERE purchased_date IS NULL
   OR revenue IS NULL;
-- Expected Result: 0

-- CHECK 3: VERIFY PURCHASE DATE RANGE
SELECT 
MIN(purchased_date), max(purchased_date)
from orders_clean;
-- RESULT:
-- First Purchase Date : 2016-09-15 12:16:38
-- Last Purchase Date  : 2018-08-29 15:00:37


-- CHECK 4: VERIFY REVENUE TOTALS
-- Total revenue from orders_clean
SELECT ROUND(SUM(revenue), 2) AS total_revenue
FROM orders_clean;

-- Total revenue from items_clean
SELECT ROUND(SUM(price), 2) AS total_revenue
FROM items_clean;
-- RESULTS:
-- Revenue from orders_clean : 13,220,248.93
-- Revenue from items_clean  : 13,220,248.93

