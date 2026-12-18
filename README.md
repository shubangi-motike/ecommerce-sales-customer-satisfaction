# E-Commerce Sales Performance and Customer Satisfaction Drivers

An end-to-end data analytics project using the Olist Brazilian E-Commerce dataset to analyse sales performance and understand factors associated with low customer satisfaction.

## Project Overview

Customer satisfaction plays an important role in the success of an e-commerce business. This project explores sales performance, delivery efficiency, product categories, and customer reviews to identify patterns associated with lower customer ratings.

## Business Objectives

- Analyse total revenue, order volume, and average order value.
- Identify monthly sales trends.
- Evaluate top- and bottom-performing product categories.
- Analyse customer review score distribution.
- Examine the relationship between delivery delays and customer ratings.
- Identify product categories associated with lower review scores.
- Explore the relationship between freight costs and customer satisfaction.

## Dataset

Olist Brazilian E-Commerce Public Dataset.

The dataset includes information about customers, orders, order items, products, payments, reviews, and product categories.

## Tools and Technologies

- SQL (MySQL): Data cleaning, transformation, and analysis.
- Microsoft Excel: Data validation and analysis.
- Power BI: Data visualisation and interactive dashboards.

## Project Workflow

1. Dataset collection and database setup.
2. Data quality assessment.
3. Data cleaning and transformation using SQL.
4. Creation of clean analytical tables.
5. Validation and export of processed datasets.
6. Exploratory data analysis.
7. Dashboard development in Power BI.
8. Business insights and recommendations.

## Data Cleaning

- Analysed order status and data quality.
- Focused the sales analysis on delivered orders.
- Converted date columns into appropriate date formats.
- Calculated order-level revenue and freight costs.
- Aggregated item and review data before joining to prevent duplicate counting.
- Translated product categories into English.
- Preserved orders without customer reviews.
- Created and validated clean analytical tables.

## Repository Structure

```text
ecommerce-sales-customer-satisfaction/
|
|-- data/
|   |-- raw/
|   |-- processed/
|
|-- sql/
|   |-- 00_setup_checks.sql
|   |-- 01_data_quality_checks.sql
|   |-- 02_create_clean_tables.sql
|   |-- 03_validate_clean_tables.sql
|
|-- excel/
|-- powerbi/
|-- images/
|-- report/
|-- README.md
|-- .gitignore
```

## Project Progress

- Dataset setup completed.
- Data quality checks completed.
- Data cleaning completed.
- Clean tables created and validated.
- Processed datasets exported.
- SQL analysis in progress.
- Excel analysis pending.
- Power BI dashboard pending.

## Data Notes
- The Import Wizard loaded only 279 of 99,224 rows into the reviews table
  because the comment fields contain line breaks. I found it by checking row
  counts after the import, then reloaded the table with LOAD DATA, skipping the
  comment columns (see sql/00b_reload_order_reviews.sql).
- After the fix, orders_clean has 96,470 delivered orders, 95,824 of them with
  a review score.
- 8 delivered orders had no delivery date and were removed, since delivery
  delay cannot be calculated for them.

## Key Findings

Will be updated after completing the analysis.

## Business Recommendations

Will be added based on the final analytical findings.