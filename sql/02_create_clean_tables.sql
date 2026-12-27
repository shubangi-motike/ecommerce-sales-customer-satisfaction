
-- PROJECT: E-COMMERCE SALES PERFORMANCE & CUSTOMER SATISFACTION
-- FILE: 02_create_clean_tables.sql
-- PURPOSE: Document cleaning decisions and create clean tables.


-- SECTION 1: DATA CLEANING DECISIONS

-- 1. Only delivered orders are included in the analysis.
-- 2. Delivered orders without delivery dates are excluded.
-- 3. Revenue is calculated using item prices. Freight is separate.
-- 4. Items are aggregated and reviews are averaged to one row per order
--    before joining, preventing duplicate counting.
-- 5. Date columns are converted from text to DATETIME.
-- 6. Product categories are translated into English.
--    Missing category names are labelled 'unknown'.
-- 7. Orders without reviews are retained. Their review_score remains NULL.


-- SECTION 2: CREATE ORDERS_CLEAN TABLE


CREATE TABLE orders_clean AS
WITH base AS(
SELECT o.order_id,
c.customer_unique_id,
c.customer_city,
c.customer_state,
str_to_date(nullif(o.order_delivered_customer_date, ''),
'%Y-%m-%d %H:%i:%s') as delivered_date, 
str_to_date(nullif(o.order_purchased_timestamp, ''),
'%Y-%m-%d %H:%i:%s') as purchased_date, 
str_to_date(nullif(o.order_estimated_delivery_date, ''),
'%Y-%m-%d %H:%i:%s') as estimated_date 
from orders o
join customers c
ON o.customer_id= c.customer_id
where o.order_status = 'delivered'
)
SELECT b.order_id,
b.customer_unique_id, 
b.customer_city,
b.customer_state,
b.delivered_date,
b.purchased_date,
b.estimated_date,
DATEDIFF(delivered_date,purchased_date) AS delivery_days,
DATEDIFF(delivered_date,estimated_date) AS delay_days,
i.items_count,
i.revenue,
i.freight,
r.review_score
FROM base b
join(
select order_id,
count(*) as items_count,
sum(price) as revenue,
sum(freight_value) as freight
from order_items
group by order_id
) i
on b.order_id = i.order_id
left join(
select order_id, avg(review_score) as review_score
from order_reviews 
group by order_id
) r
on b.order_id = r.order_id 
where b.delivered_date is not null;


-- SECTION 3: CREATE ITEMS_CLEAN TABLE


-- The CSV import added hidden characters (a byte order mark) to the start of
-- this column name, so it is renamed before joining.
alter table category_translation
rename column `ï»¿product_category_name`
to product_category_name;



create table items_clean as 
select
i.order_id,
i.product_id,
i.price,
i.freight_value,
coalesce(t.product_category_name_english, 'unknown')as category
from order_items i
join orders_clean oc
on i.order_id = oc.order_id
left join products p
on i.product_id = p.product_id
left join category_translation t
on p.product_category_name = t.product_category_name;