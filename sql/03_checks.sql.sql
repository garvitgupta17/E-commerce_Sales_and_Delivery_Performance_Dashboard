SELECT
    (SELECT COUNT(*) FROM analytics.vw_order_base)
        AS order_base_rows,

    (SELECT COUNT(*) FROM analytics.vw_category_sales)
        AS category_count,

    (SELECT COUNT(*) FROM analytics.vw_customer_summary)
        AS customer_count,

    (SELECT COUNT(*) FROM analytics.vw_delivery_reviews)
        AS delivery_rows,

    (SELECT SUM(items_revenue)
     FROM analytics.vw_order_base)
        AS order_base_revenue,

    (SELECT SUM(total_revenue)
     FROM analytics.vw_category_sales)
        AS category_revenue,

    (SELECT SUM(total_revenue)
     FROM analytics.vw_customer_summary)
        AS customer_revenue;


