# Online Retail Data Analysis using SQL Server

## Project Overview

This project focuses on analyzing an online retail dataset using Microsoft SQL Server. The objective is to explore sales performance, identify business trends, analyze customer purchasing behavior, and generate meaningful business insights using SQL queries.

## Tools & Technologies

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL

## Dataset

- **Dataset:** UCI Online Retail Dataset
- **Source:** [UCI Machine Learning Repository](https://archive.ics.uci.edu/dataset/352/online+retail)
- **Original Records:** 541,909
- **Columns:** 8
- **Period:** December 2010 – December 2011
- **Countries:** 38

The dataset contains transaction-level information, including invoice numbers, product details, quantities, invoice dates, unit prices, customer IDs, and countries.

## Project Workflow

1. Data import and staging table creation.
2. Data type conversion and cleaning.
3. Missing-value analysis.
4. Duplicate-record analysis.
5. Cancellation and return analysis.
6. Sales and revenue analysis.
7. Product and country-wise analysis.
8. Monthly revenue trend analysis.
9. Customer behavior and segmentation.

## SQL Concepts Used

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate Functions (COUNT, SUM, AVG, MIN, MAX)
- DISTINCT
- CASE WHEN
- Common Table Expressions (CTEs)
- Window Functions
- DENSE_RANK() and LAG()
- Date and String Functions
- CAST and CONVERT
- NULL Handling
- Duplicate Detection
- Customer Segmentation

## Business Questions Answered

This project covers 20 practical SQL business questions:

1. Basic Data Exploration
2. Date Range Analysis
3. Missing Values Analysis
4. Duplicate Records Analysis
5. Total Extra Duplicate Records
6. Cancelled Invoice Analysis
7. Negative Quantity Analysis
8. Overall Sales Performance
9. Country-wise Sales Analysis
10. Top 10 Products by Quantity Sold
11. Top 10 Products by Revenue
12. Monthly Sales Trend Analysis
13. Month-over-Month (MoM) Revenue Growth
14. Year-over-Year (YoY) Revenue Growth
15. Average Order Value (AOV)
16. Customer Purchase Analysis
17. Top 10 Customers by Revenue
18. Customer Segmentation by Revenue
19. Customer Retention Analysis
20. Customer Purchase Frequency Analysis

## SQL Scripts

The SQL queries are organised into seven separate files:

| File | Analysis |
|---|---|
| [01_data_exploration.sql](sql/01_data_exploration.sql) | Data Exploration |
| [02_data_quality_analysis.sql](sql/02_data_quality_analysis.sql) | Data Quality and Duplicate Analysis |
| [03_cancellation_returns_analysis.sql](sql/03_cancellation_returns_analysis.sql) | Cancellations and Negative Quantities |
| [04_sales_analysis.sql](sql/04_sales_analysis.sql) | Overall and Country-wise Sales |
| [05_product_analysis.sql](sql/05_product_analysis.sql) | Product Performance |
| [06_revenue_trend_analysis.sql](sql/06_revenue_trend_analysis.sql) | Monthly Trends and Revenue Growth |
| [07_customer_analysis.sql](sql/07_customer_analysis.sql) | Customer Analysis and Segmentation |

## Key Findings

| Metric | Result |
|---|---:|
| Total Records | 541,909 |
| Unique Invoices | 25,900 |
| Unique Customers | 4,372 |
| Unique Products | 3,958 |
| Countries | 38 |
| Positive-Quantity Sales Revenue | £10,644,560.42 |
| Positive-Quantity Units Sold | 5,660,981 |
| Cancelled Invoice Records | 9,288 |
| Extra Duplicate Records | 5,270 |
| Average Order Value | £513.54 |

**Note:** Extra duplicate records were identified using selected transaction columns. They do not necessarily represent exact full-row duplicates.

## Business Insights

- November 2011 recorded the highest monthly revenue of £1,509,496.33.
- The United Kingdom generated the highest sales revenue.
- Product rankings differ depending on whether performance is measured by quantity sold or revenue generated.
- Customer segmentation helps identify high-value, medium-value, and low-value customers.
- Customer retention analysis identifies customers who made purchases across multiple months.
- Revenue was calculated using `SUM(Quantity * UnitPrice)` for positive-quantity transactions.

For detailed findings and business recommendations, see [Business Insights](insights/business_insights.md).

**Data Consideration:** December 2011 contains records only through December 9, so it represents an incomplete month.

## Repository Structure

```text
online-retail-sql-data-analysis/
│
├── README.md
├── LICENSE
│
├── sql/
│   ├── 01_data_exploration.sql
│   ├── 02_data_quality_analysis.sql
│   ├── 03_cancellation_returns_analysis.sql
│   ├── 04_sales_analysis.sql
│   ├── 05_product_analysis.sql
│   ├── 06_revenue_trend_analysis.sql
│   └── 07_customer_analysis.sql
│
└── insights/
    └── business_insights.md
```

## Learning Outcomes

Through this project, I strengthened my practical SQL skills in:

- Data exploration and data cleaning
- Writing analytical SQL queries
- Working with aggregations and CTEs
- Applying window functions
- Analyzing sales and revenue trends
- Customer segmentation and retention analysis
- Translating raw transactional data into meaningful business insights

## Author

**Samala Sindhu**

- GitHub: [sindhusamala-22](https://github.com/sindhusamala-22)
