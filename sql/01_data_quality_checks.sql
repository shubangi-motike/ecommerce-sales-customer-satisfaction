
-- PROJECT: E-COMMERCE SALES PERFORMANCE & CUSTOMER SATISFACTION
-- FILE: DATA QUALITY CHECKS
-- PURPOSE: Inspect the raw dataset before cleaning.


-- 1. ORDER STATUS DISTRIBUTION
SELECT order_status, COUNT(*) AS orders
FROM orders
GROUP BY order_status
ORDER BY orders DESC;
-- Key finding:
-- Delivered orders: 96,478
-- shipped	1107
-- canceled	625
-- unavailable	609
-- invoiced	314
-- processing	301
-- created	5
-- approved	2
-- Total orders: 99,441

-- 2. CHECK FOR DUPLICATE ORDER IDs
select order_id, count(*)
from orders 
group by order_id
having count(*)>1;
-- Result: No duplicate order IDs found.

-- 3. COMPARE CUSTOMER IDs WITH UNIQUE CUSTOMER IDs
select count(distinct customer_id) as customer_ids,
count(distinct  customer_unique_id) as real_customers
from customers;
-- customer_ids: 99,441
-- real_customers: 96,096

-- 4. CHECK DELIVERED ORDERS WITH MISSING DELIVERY DATES
select count(*)
from orders
where order_status ='delivered'
AND (
    order_delivered_customer_date IS NULL
    OR TRIM(order_delivered_customer_date) = ''
);
-- RESULT: 8 delivered orders have no delivery date.
-- DECISION: removed from orders_clean (cannot calculate delay).
-- CHECK: 96,478 delivered - 8 = 96,470 rows in orders_clean.

-- 5. CHECK ORDERS WITH MULTIPLE REVIEWS
select count(*) as orders_with_multiple_review
from(
select order_id 
from order_reviews
group by order_id
having count(*) >1
) as temp;
-- orders_with_multiple_review
-- 547

-- 6. CHECK ORDERS WITHOUT ITEMS
select count(*)
from orders o
left join order_items i
on o.order_id=i.order_id
where i.order_id is null;
-- count(*)
-- 775

