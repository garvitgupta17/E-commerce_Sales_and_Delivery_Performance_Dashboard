\copy (SELECT * FROM analytics.vw_order_base) TO '/Users/apple/Desktop/olist-dashboard/tableau/order_base.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy (SELECT * FROM analytics.vw_category_sales) TO '/Users/apple/Desktop/olist-dashboard/tableau/category_sales.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy (SELECT * FROM analytics.vw_customer_summary) TO '/Users/apple/Desktop/olist-dashboard/tableau/customer_summary.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')

\copy (SELECT * FROM analytics.vw_delivery_reviews) TO '/Users/apple/Desktop/olist-dashboard/tableau/delivery_reviews.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8')