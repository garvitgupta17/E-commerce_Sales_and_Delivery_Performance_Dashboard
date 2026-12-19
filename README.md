# Brazilian E-Commerce Analytics

An end-to-end e-commerce analytics project using **PostgreSQL** for data 
preparation and analysis and **Tableau Public** for interactive data 
visualization.

## Project Overview

This project analyzes Brazilian e-commerce data to understand sales 
performance, customer purchasing behavior, product category revenue, and 
delivery performance.

The workflow includes data profiling, SQL transformations, analytical view 
creation, data validation, and dashboard development.

## Tech Stack

- **Database:** PostgreSQL
- **Database Client:** pgAdmin 4
- **Visualization:** Tableau Public
- **Data Processing:** SQL
- **Version Control:** Git and GitHub

## Dashboards

Explore the interactive dashboards:

[View the Tableau Public 
Dashboard](https://public.tableau.com/views/Brazilian_Ecommerce_Analytics_17976145633990/Dashboard1-ExecutiveOverview?:language=en-US&:display_count=n)

The workbook contains three dashboards:

1. **Executive Overview** — delivered orders, delivered revenue, customer 
count, monthly revenue trends, and product category analysis.
2. **Customer Insights** — customer segmentation, revenue distribution, 
and top customers.
3. **Delivery Performance** — early and late deliveries, state-level 
delivery performance, and delivery delay versus review score.

## Key Findings

- 96,478 delivered orders.
- R$13.22 million in delivered item revenue.
- 93,358 unique customers with delivered orders.
- 8.11% late delivery rate among delivered orders with valid delivery 
dates.
- 90,557 one-time customers and 2,801 repeat customers.
- Product category analysis covers all order statuses, with total item 
revenue of R$13.59 million.

## SQL Analysis

The project uses PostgreSQL analytical views to prepare data for 
visualization:

- Review deduplication using `DISTINCT ON`.
- Order-level item and payment aggregation.
- Delivered order analysis.
- Product category revenue analysis.
- Customer-level purchase summaries.
- Delivery performance and review analysis.

## Data Notes

The analytical datasets have different populations:

- Category sales include items across all order statuses.
- Delivered order and customer analyses use delivered orders.
- Delivery performance excludes delivered orders with missing actual 
delivery dates.

These distinctions are maintained to avoid misleading comparisons.

## Repository Structure

- `sql/` — SQL scripts for profiling, transformations, and analytical 
views.
- `tableau/` — packaged Tableau workbook.
- `screenshots/` — dashboard previews.
- `docs/` — project notes and documentation.

## Dataset

The project uses the Brazilian E-Commerce Public Dataset by Olist, 
available on Kaggle.

[Olist Brazilian E-Commerce 
Dataset](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

## Author

Garvit Gupta

B.Tech – Artificial Intelligence and Data Science

[LinkedIn](https://www.linkedin.com/in/garvitgupta-ai/) | 
[GitHub](https://github.com/garvitgupta17)
