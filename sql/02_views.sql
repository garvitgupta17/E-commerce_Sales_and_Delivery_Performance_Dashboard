-- Olist E-commerce Project
-- File: 02_views.sql

-- ==========================================
-- SECTION 1: CREATE ANALYTICS SCHEMA
-- ==========================================

CREATE SCHEMA IF NOT EXISTS analytics;

-- ==========================================
-- SECTION 2: HELPER VIEWS
-- ==========================================

-- 2.1 Deduplicate reviews
-- One review per order: the latest answered one

CREATE OR REPLACE VIEW analytics.vw_reviews_dedup AS
SELECT DISTINCT ON (order_id)
	order_id,
	review_score::INT AS review_score
FROM raw.order_reviews
WHERE review_score ~ '^[1-5]$'
ORDER BY order_id, review_answer_timestamp DESC NULLS LAST;

-- 2.2 Aggregate order items
-- Item totals per order

SELECT * FROM raw.order_items LIMIT 10;

CREATE OR REPLACE VIEW analytics.vw_order_items AS
SELECT 
	order_id,
	COUNT(*) AS item_count,
	SUM(price::NUMERIC) AS items_revenue,
	SUM(freight_value::NUMERIC) AS freight_total
FROM raw.order_items
GROUP BY order_id;

-- 2.2 Aggregate order payments
-- Payment totals per order and the largest payment type

CREATE OR REPLACE VIEW analytics.vw_order_payments AS
SELECT 
	order_id,
	COUNT(*) AS payment_count,
	SUM(payment_value::NUMERIC) AS payment_total,
	MAX(payment_installments::INT) AS installments_max
FROM raw.order_payments
GROUP BY order_id;

-- ==========================================
-- SECTION 2: BASE VIEWS
-- ==========================================

-- Main View: One row per delivered order

CREATE OR REPLACE VIEW analytics.vw_order_base AS
SELECT
	o.order_id,

	-- Customer information
	c.customer_id,
	c.customer_unique_id,
	c.customer_city,
	c.customer_state,

	-- Order information
	o.order_status,
	o.order_purchase_timestamp::TIMESTAMP AS order_purchase_timestamp,
	o.order_approved_at::TIMESTAMP AS order_approved_at,
	o.order_delivered_carrier_date::TIMESTAMP AS order_delivered_carrier_date,
	o.order_delivered_customer_date::TIMESTAMP AS order_delivered_customer_date,
	o.order_estimated_delivery_date::TIMESTAMP AS order_estimated_delivery_date,

	-- Item information
	oi.item_count,
	oi.items_revenue,
	oi.freight_total,

	-- Payment information
	op.payment_count,
	op.payment_total,
	op.installments_max,

	-- Review information
	r.review_score

FROM raw.orders o

INNER JOIN raw.customers c
	ON o.customer_id = c.customer_id

INNER JOIN analytics.vw_order_items oi
	ON o.order_id = oi.order_id

LEFT JOIN analytics.vw_order_payments op
	ON o.order_id = op.order_id

LEFT JOIN analytics.vw_reviews_dedup r
	ON o.order_id = r.order_id

WHERE o.order_status = 'delivered';

-- ==========================================
-- SECTION 3: REPORTING VIEWS FOR TABLEAU
-- ==========================================

-- Reporting View 1: Category-level sales
-- Monthly revenue by product category (different grain from the base view)

CREATE OR REPLACE VIEW analytics.vw_category_sales AS
SELECT
	COALESCE(
		pct.product_category_name_english,
		'unknown'
	) AS product_category,
	COUNT(DISTINCT oi.order_id) AS total_orders,
	COUNT(*) AS total_items,
	SUM(oi.price::NUMERIC) AS total_revenue,
	SUM(oi.freight_value::NUMERIC) AS total_freight
	
FROM raw.order_items oi

LEFT JOIN raw.products p
	ON oi.product_id = p.product_id
	
LEFT JOIN raw.product_category_translation pct
	ON p.product_category_name = pct.product_category_name

GROUP BY
	COALESCE(
		pct.product_category_name_english,
		'unknown'
	);

-- Reporting View 2: Customer-level summary
-- One row per customer (repeat-customer analysis)

CREATE OR REPLACE VIEW analytics.vw_customer_summary AS
SELECT 
	customer_unique_id,
	MAX(customer_city) AS customer_city,
	MAX(customer_state) AS customer_state,
	COUNT(DISTINCT order_id) AS total_orders,
	SUM(item_count) AS total_items,
	SUM(items_revenue) AS total_revenue,
	SUM(freight_total) AS total_freight_total,
	ROUND(
		SUM(items_revenue) / COUNT(DISTINCT order_id),
		2
	) AS avg_order_value,
	MIN(order_purchase_timestamp) AS first_order_date,
	MAX(order_purchase_timestamp) AS last_order_date
FROM analytics.vw_order_base
GROUP BY customer_unique_id;

-- Reporting View 3: Delivery performance and reviews
-- Review score by delivery delay bucket

CREATE OR REPLACE VIEW analytics.vw_delivery_reviews AS
SELECT 
	order_id,
	customer_state,
	
	order_purchase_timestamp,
	order_delivered_customer_date,
	order_estimated_delivery_date,

	EXTRACT(
		EPOCH FROM (
			order_delivered_customer_date -
			order_purchase_timestamp
		)
	) / 86400.0 AS delivery_days,

	EXTRACT(
		EPOCH FROM (
			order_delivered_customer_date -
			order_estimated_delivery_date
		)
	) / 86400.0 AS delay_days,

	CASE
		WHEN
			order_delivered_customer_date > 
			order_estimated_delivery_date 
		THEN 'Late'
		
		WHEN
			order_delivered_customer_date <
			order_estimated_delivery_date
		THEN 'Early'
		
		ELSE 'On Time'
	END AS delivery_status,
		
	review_score
	
FROM analytics.vw_order_base
WHERE order_delivered_customer_date IS NOT NULL;

	