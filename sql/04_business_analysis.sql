-- Q1: What are total revenue, orders and average order value (AOV)?
select 
count(*) AS total_orders,
ROUND(SUM(revenue),2) AS total_revenue,
ROUND(SUM(revenue)/count(*), 2) AS avg_order_value
FROM orders_clean;
-- RESULT:
-- Total Orders       : 96,470
-- Total Revenue      : 13,220,248.93
-- Average Order Value: 137.04


-- Q2: What is the monthly revenue trend?
with monthly as (
select
DATE_FORMAT(purchased_date, '%Y-%m') as month,
count(*) AS orders,
sum(revenue) AS revenue
from orders_clean
where purchased_date >= '2017-01-01' AND purchased_date < '2018-09-01'
group by DATE_FORMAT(purchased_date, '%Y-%m')
)
select 
month,
orders,
ROUND(revenue,0) AS revenue,
ROUND(100 * (revenue-LAG(revenue) over(ORDER BY month))/LAG(revenue) over(ORDER BY month),1) AS mom_growth_pect
from monthly
ORDER BY month;
-- RESULT:
-- month     orders   revenue   mom_growth_pct
-- 2017-01      750    111798   NULL
-- 2017-02     1653    234223   109.5
-- 2017-03     2546    359199   53.4
-- 2017-04     2303    340670   -5.2
-- 2017-05     3545    489159   43.6
-- 2017-06     3135    421923   -13.7
-- 2017-07     3872    481605   14.1
-- 2017-08     4193    554700   15.2
-- 2017-09     4150    607400   9.5
-- 2017-10     4478    648248   6.7
-- 2017-11     7288    987648   52.4
-- 2017-12     5513    726033   -26.5
-- 2018-01     7069    924645   27.4
-- 2018-02     6555    826437   -10.6
-- 2018-03     7003    953356   15.4
-- 2018-04     6798    973534   2.1
-- 2018-05     6749    977545   0.4
-- 2018-06     6096    855592   -12.5
-- 2018-07     6156    867486   1.4
-- 2018-08     6351    838577   -3.3
--
-- INSIGHT: Revenue grew from about 112K in Jan 2017 to a peak of 987,648 in
-- Nov 2017 (+52.4% on the month, likely Black Friday), then fell 26.5% in
-- December. In 2018 revenue stays in a 825K-978K range with no further growth,
-- so the business has plateaued.


--Q3: Top and bottom product categories by revenue
select 
category,
ROUND(sum(price),0) as revenue,
COUNT(DISTINCT order_id) as orders,
ROUND(100* SUM(price)/SUM(SUM(price)) OVER(),1) AS pct_o_revenue,
RANK() OVER(ORDER BY SUM(price) DESC) AS revenue_rank
from items_clean
GROUP BY category
order by revenue_rank;
-- TOP 5 CATEGORIES BY REVENUE
-- Category                 Revenue    Orders    pct_o_revenue   revenue_rank
-- health_beauty            1233132    8647      9.3                   1
-- watches_gifts            1165899    5493      8.8                   2
-- bed_bath_table           1023435    9272      7.7                   3
-- sports_leisure            954674    7529      7.2                   4
-- computers_accessories     888614    6529      6.7                   5

-- BOTTOM 5 CATEGORIES BY REVENUE
-- Category                   Revenue   Orders   pct_o_revenue  revenue_rank
-- flowers                    1110      29       0                  68
-- home_comfort_2              760      24       0                  69
-- cds_dvds_musicals            730      12       0                 70
-- fashion_childrens_clothes    520       7       0                 71
-- security_and_services        283       2       0                 72


-- Q4 : Top states by sales
select
customer_state,
count(*) as orders,
ROUND(SUM(revenue),0) as revenue,
ROUND(100*SUM(revenue)/SUM(SUM(revenue)) OVER(),1) AS pct_of_total 
from orders_clean
group by customer_state
order by revenue DESC;
-- RESULT: TOP 5 STATES BY REVENUE
-- customer_state    orders    revenue    pct_of_total
-- SP                40494     5066563    38.3
-- RJ                12350     1759651    13.3
-- MG                11354     1552482    11.7
-- RS                 5344      728718     5.5
-- PR                 4923      666064     5.0


Section B: Customer satisfaction drivers
Q5: How are review scores spread?
select
count(*)  AS rated_orders,
ROUND(AVG(review_score),2) AS avg_score,
ROUND(100*SUM(review_score<=2)/count(*),1) AS pct_low_rated,
ROUND(100*SUM(review_score>=4)/count(*),1) AS pct_high_rated
from orders_clean
where review_score IS NOT NULL;
-- RESULT:
-- rated_orders   avg_score   pct_low_rated   pct_high_rated
-- 95824          4.16        12.8            78.9

SELECT
ROUND(review_score) as stars
count(*)  AS orders
ROUND(100* COUNT(*)/SUM(COUNT(*)) OVER(),1) AS pct
from orders_clean
WHERE order_reviews IS NOT NULL
GROUP BY ROUND(review_score)
ORDER BY stars;
-- RESULT:
-- stars   orders   pct
-- 1        9312     9.7
-- 2        2924     3.1
-- 3        7946     8.3
-- 4       18892    19.7
-- 5       56750    59.2
--
-- INSIGHT: Customers are mostly satisfied: the average score is 4.16 and
-- 78.9% of rated orders get 4 or 5 stars. But 12.8% are low-rated (1-2 stars),
-- and most of those are 1-star (9.7%), so unhappy customers tend to give the
-- lowest score. This 12.8% is the baseline that Q6 to Q8 compare against.