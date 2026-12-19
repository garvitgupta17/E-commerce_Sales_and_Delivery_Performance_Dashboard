# Olist Dataset – Data Profiling Notes

## 1. Dataset Overview

The Brazilian E-Commerce Public Dataset by Olist contains 99,441 orders covering September 2016 to October 2018.

Initial data profiling was performed using PostgreSQL to understand the dataset structure, identify data-quality issues, and establish appropriate analytical decisions before building Tableau dashboards.

## 2. Order Status Distribution

**Analysis:** Count of orders grouped by `order_status`.

| Order Status | Total Orders |
|---|---:|
| Delivered | 96,478 |
| Shipped | 1,107 |
| Canceled | 625 |
| Unavailable | 609 |
| Invoiced | 314 |
| Processing | 301 |
| Created | 5 |
| Approved | 2 |
| **Total** | **99,441** |

**Observation:** Approximately 97% of orders are marked as delivered.

**Decision:** Delivered orders are analyzed separately from other order statuses for delivery and customer performance analysis.

## 3. Monthly Order Distribution

**Analysis:** Orders grouped by purchase month.

| Month | Total Orders |
|---|---:|
| Sep 2016 | 4 |
| Oct 2016 | 324 |
| Dec 2016 | 1 |
| Jan 2017 | 800 |
| Feb 2017 | 1,780 |
| Mar 2017 | 2,682 |
| Apr 2017 | 2,404 |
| May 2017 | 3,700 |
| Jun 2017 | 3,245 |
| Jul 2017 | 4,026 |
| Aug 2017 | 4,331 |
| Sep 2017 | 4,285 |
| Oct 2017 | 4,631 |
| Nov 2017 | 7,544 |
| Dec 2017 | 5,673 |
| Jan 2018 | 7,269 |
| Feb 2018 | 6,728 |
| Mar 2018 | 7,211 |
| Apr 2018 | 6,939 |
| May 2018 | 6,873 |
| Jun 2018 | 6,167 |
| Jul 2018 | 6,292 |
| Aug 2018 | 6,512 |
| Sep 2018 | 16 |
| Oct 2018 | 4 |

**Observation:** Most order activity occurs between 2017 and August 2018. The beginning and end of the dataset contain unusually low monthly order volumes.

**Decision:** These low-volume periods should be considered when interpreting monthly trends. They are retained rather than removed without evidence that the records are invalid.

## 4. Missing Delivery Dates

**Analysis:** Delivered orders with NULL `order_delivered_customer_date`.

**Observation:** 8 delivered orders have missing actual delivery dates.

**Decision:** Retain these orders in the delivered-order base dataset, but exclude them from delivery-time and delivery-delay calculations because the actual delivery date is unavailable.

## 5. Duplicate Records and Multiple Reviews

**Analysis:**
- Duplicate order IDs in the orders table: 0.
- Orders with multiple review records: 547.

**Observation:** Multiple reviews can cause duplicate order-level records when review data is joined directly with orders.

**Decision:** Use PostgreSQL `DISTINCT ON` to retain one valid review per order, selecting the latest answered review using `review_answer_timestamp DESC NULLS LAST`.

This ensures that orders without an answered review are not incorrectly prioritized over answered reviews.

## 6. Customer Identification

**Analysis:**

| Metric | Count |
|---|---:|
| Distinct `customer_id` | 99,441 |
| Distinct `customer_unique_id` | 96,096 |

**Observation:** A single real customer can have multiple customer IDs across different orders.

**Decision:** Use `customer_unique_id` for customer-level analysis and repeat-purchase identification instead of counting each `customer_id` as a separate customer.

## 7. Missing Product Categories

**Analysis:** Products with missing `product_category_name`.

**Observation:** 610 products have missing product category information.

**Decision:** Use the category label `unknown` through `COALESCE` rather than discarding these products. This preserves their contribution to category-level analysis.

## 8. Missing Payment Record

**Analysis:** A delivered order was identified without a corresponding payment record.

**Observation:** One delivered order has customer and item information but no matching payment record.

**Decision:** Retain the order in the analytical base view by using a `LEFT JOIN` for payment data. Payment-related fields remain NULL rather than being replaced with zero, preserving the distinction between missing information and an actual zero payment.

## 9. Conclusion

The initial profiling established the key characteristics and data-quality considerations of the Olist dataset.

The main findings include:

- 99,441 total orders, of which 96,478 are delivered.
- Low order volumes at the beginning and end of the dataset.
- Eight delivered orders with missing actual delivery dates.
- No duplicate order IDs in the orders table.
- 547 orders with multiple review records.
- 96,096 distinct customer identities based on `customer_unique_id`.
- 610 products with missing category information.
- One delivered order without a corresponding payment record.

These findings informed the data preparation strategy used in PostgreSQL.

The next stage involved creating analytical views, converting text-based fields into appropriate data types, aggregating transactional data, handling missing values, and validating metrics before exporting datasets to Tableau Public.