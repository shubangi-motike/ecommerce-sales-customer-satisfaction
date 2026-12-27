# E-Commerce Sales Performance & Customer Satisfaction Drivers

## Problem
Which factors drive sales and low customer ratings on Olist, a Brazilian e-commerce marketplace?

## Tools
- **MySQL:** data checks, cleaning and analysis
- **Excel:** validation of results
- **Power BI (DAX):** interactive dashboard

## Dashboard
![Sales Overview](images/Sales%20Overview.png)
![Customer Satisfaction](images/Customer%20Satisfaction.png)

## Data Issue Found and Fixed
- **Problem:** the first import of the customer reviews CSV into MySQL loaded only 279 rows, because the review comments contain line breaks.
- **Fix:** I loaded the file into a new table with `LOAD DATA LOCAL INFILE` (99,224 rows), replaced the incomplete table, and rebuilt the clean orders table.
- **Why it mattered:** review scores are the base of the satisfaction analysis, so missing rows would have made the results unreliable.
- **Result:** orders with a review score went from 270 to 95,824.

Script: [`sql/00b_reload_order_reviews.sql`](sql/00b_reload_order_reviews.sql)

## Key Findings
- Revenue was BRL 13.22M from 96,470 orders, with an average order value of BRL 137.04.
- São Paulo (SP) generated BRL 5.07M, about 38% of revenue.
- Average review score fell from 4.29 for on-time orders to 1.70 for orders over 7 days late.
- 6.8% of orders were late, and 12.8% of rated orders got 1 or 2 stars.
- Office furniture was the lowest-rated category (3.64, minimum 100 orders).
- Shipping cost share had only a small link with ratings (4.21 to 4.11).

## Recommendations
1. Reduce late deliveries first, especially those over 3 days late.
2. Warn customers early when an order is delayed.
3. Review product quality and delivery for office furniture.

## Project Files
- `sql/`: SQL scripts, numbered in the order they were run
- `excel/`: validation workbook
- `powerbi/`: dashboard file
- `images/`: dashboard screenshots

## Data
[Olist Brazilian E-Commerce dataset (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce). Raw files are not included in this repository.