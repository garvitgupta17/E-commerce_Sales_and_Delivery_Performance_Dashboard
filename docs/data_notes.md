# Olist Dataset – Data Profiling Notes

## 1. Order Status Distribution
- Query: Order count grouped by order_status.
- Observation: 
"order_status"	"total_orders"
"delivered"	    96478
"shipped"	    1107
"canceled"	    625
"unavailable"	609
"invoiced"	    314
"processing"	301
"created"	    5
"approved"	    2
- Decision: Identify delivered orders separately from other statuses.

## 2. Monthly Order Distribution
- Query: Orders grouped by purchase month.
- Observation:
"month"	"total_orders"
"2016-09-01"	4
"2016-10-01"	324
"2016-12-01"	1
"2017-01-01"	800
"2017-02-01"	1780
"2017-03-01"	2682
"2017-04-01"	2404
"2017-05-01"	3700
"2017-06-01"	3245
"2017-07-01"	4026
"2017-08-01"	4331
"2017-09-01"	4285
"2017-10-01"	4631
"2017-11-01"	7544
"2017-12-01"	5673
"2018-01-01"	7269
"2018-02-01"	6728
"2018-03-01"	7211
"2018-04-01"	6939
"2018-05-01"	6873
"2018-06-01"	6167
"2018-07-01"	6292
"2018-08-01"	6512
"2018-09-01"	16
"2018-10-01"	4
- Decision: Identify months with unusually low order volumes.

## 3. Missing Delivery Dates
- Query: Delivered orders with NULL delivery dates.
- Observation: 8
- Decision: Exclude these records from delivery-performance analysis.

## 4. Duplicate Records
- Duplicate order IDs: 0
- Multiple reviews per order: 547 orders have more than one review
- Decision: Investigate duplicates and retain the latest answered review per order.

## 5. Customer Analysis
- Distinct customer IDs: 99441
- Distinct customer unique IDs: 96096
- Decision: Use customer_unique_id for repeat-customer analysis.

## 6. Missing Product Categories
- Missing category count: 610
- Decision: Handle missing categories using an unknown category label.

## Conclusion
## Conclusion

The Olist dataset contains 99,441 orders covering the period from September 2016 to October 2018. The initial profiling revealed several important data characteristics and quality issues that need to be considered before performing business analysis.

Key observations:

1. **Order Status:** Out of 99,441 orders, 96,478 are marked as delivered. The remaining records belong to different statuses, including shipped, canceled, unavailable and processing.

2. **Monthly Distribution:** Order volumes are concentrated between 2017 and August 2018. The initial months of the dataset and the final months (September–October 2018) have significantly fewer orders, which should be considered when analysing monthly trends.

3. **Missing Delivery Dates:** Eight orders marked as delivered have missing customer delivery dates. These records will be excluded from delivery-performance calculations.

4. **Duplicate Records:** No duplicate order IDs were found in the orders table. However, 547 orders have multiple review records. The latest answered review will be retained for order-level review analysis.

5. **Customer Identification:** The dataset contains 99,441 distinct customer IDs and 96,096 distinct customer unique IDs. The customer_unique_id field will be used to identify customers and analyse repeat purchasing behaviour.

6. **Missing Product Categories:** A total of 610 products have missing category information. These records will be assigned an 'unknown' category during analysis rather than being discarded.

Overall, the dataset is suitable for further analysis, provided that the identified missing values, multiple reviews and irregular monthly distributions are handled appropriately. The next stage will focus on creating cleaned SQL views, converting data types, joining related tables and preparing analytical datasets for Tableau dashboards.

One delivered order was found without a corresponding payment record. The order was retained in the analytical base view by using a LEFT JOIN for payment data. Its payment-related fields remain NULL to preserve the distinction between missing information and zero payment.
