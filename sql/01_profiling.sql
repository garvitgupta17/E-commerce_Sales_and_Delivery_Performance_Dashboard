-- Order status mix
SELECT order_status, COUNT(*) FROM raw.orders GROUP BY 1 ORDER BY 2 DESC;
 
-- Date range and orders per month (look for sparse months at the start and end)
SELECT DATE_TRUNC('month', order_purchase_timestamp::timestamp)::date AS month, COUNT(*)
FROM raw.orders GROUP BY 1 ORDER BY 1;
 
-- Delivered orders with no delivered date
SELECT COUNT(*) FROM raw.orders
WHERE order_status = 'delivered' AND order_delivered_customer_date IS NULL;
 
-- Duplicate keys
SELECT COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_orders FROM raw.orders;
SELECT order_id, COUNT(*) FROM raw.order_reviews GROUP BY 1 HAVING COUNT(*) > 1 LIMIT 10;
 
-- Customers: customer_id is per order, customer_unique_id is the person
SELECT COUNT(DISTINCT customer_id) AS customer_ids, COUNT(DISTINCT customer_unique_id) AS people
FROM raw.customers;
 
-- Missing product categories
SELECT COUNT(*) FROM raw.products WHERE product_category_name IS NULL;
