-- =====================================================================
-- 00b_reload_order_reviews.sql
-- The Import Wizard loaded only 279 rows into order_reviews, because the
-- comment columns contain line breaks. The table was reloaded with
-- LOAD DATA (99,224 rows). 
-- =====================================================================

-- Setup (one time): connection setting OPT_LOCAL_INFILE=1 in Edit Connection >
-- Advanced > Others, then reconnect and run:
SET GLOBAL local_infile = 1;

-- 1. New table with the columns needed
CREATE TABLE order_reviews_new (
  review_id               VARCHAR(50),
  order_id                VARCHAR(50),
  review_score            INT,
  review_creation_date    VARCHAR(30),
  review_answer_timestamp VARCHAR(30)
);

-- 2. Load the file (comment columns go into @title and @message and are ignored)
LOAD DATA LOCAL INFILE 'C:/Users/Motike Shubangi/OneDrive/Documents/GitHub/ecommerce-sales-customer-satisfaction/data/raw/olist_order_reviews_dataset.csv'
INTO TABLE order_reviews_new
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' OPTIONALLY ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(review_id, order_id, review_score, @title, @message,
 review_creation_date, review_answer_timestamp);

-- 3. Check the load
SELECT COUNT(*) AS review_rows, COUNT(DISTINCT order_id) AS orders
FROM order_reviews_new;
-- RESULT: review_rows = 99,224 | orders = 98,673

-- 4. Replace the old, incomplete table
DROP TABLE order_reviews;
RENAME TABLE order_reviews_new TO order_reviews;

-- 5. orders_clean was dropped and rebuilt with the same query as in
--    02_create_clean_tables.sql, so review_score is now filled in.
SELECT COUNT(*) AS total_rows, COUNT(review_score) AS with_review
FROM orders_clean;
-- RESULT: total_rows = 96,470 | with_review = 95,824
-- (before the fix, only 270 orders had a review score)