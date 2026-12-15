
-- 1. Check row counts
SELECT 'customers' AS tbl,
count(*) AS count_rows FROM customers
UNION ALL select 'orders',count(*) from orders
UNION ALL select 'order_items',count(*) from order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'category_translation', COUNT(*) FROM category_translation;
 

describe customers;
describe orders;
describe order_items;
describe order_payments;
describe order_reviews;
describe products;
describe category_translation;
