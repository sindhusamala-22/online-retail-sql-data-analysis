# Business Insights – Online Retail Data Analysis

## 1. Dataset Overview

- **Dataset:** UCI Online Retail Dataset
- **Total Records:** 541,909
- **Unique Invoices:** 25,900
- **Unique Customers:** 4,372
- **Unique Products:** 3,958
- **Countries:** 38
- **Period:** December 2010 – December 2011

The dataset contains online retail transactions, including invoice details, products, quantities, prices, customer IDs, and countries.

## 2. Data Quality Insights

- Identified 1,454 missing values in the Description column.
- Identified 135,080 missing values in the CustomerID column.
- Identified 4,881 duplicate groups based on selected transaction columns.
- Found 5,270 extra duplicate records beyond one record per duplicate group.
- Identified cancelled invoices and negative-quantity transactions for separate analysis.

**Business Insight:**

Missing customer IDs can limit customer-level analysis. Duplicate records should be investigated before removal to avoid accidentally deleting valid transactions.

## 3. Sales Performance Insights

| Metric | Result |
|---|---:|
| Positive-quantity sales records | 531,285 |
| Unique sales invoices | 20,728 |
| Total quantity sold | 5,660,981 |
| Total sales revenue | £10,644,560.42 |
| Average Order Value | £513.54 |

**Business Insight:**

The business generated approximately £10.64 million in revenue from positive-quantity transactions. The average invoice value was £513.54.

## 4. Cancellation and Returns Insights

- Cancelled invoice records: 9,288.
- Unique cancelled invoices: 3,836.
- Total negative quantity: -484,531.
- Revenue impact of negative-quantity transactions: -£896,812.49.

**Business Insight:**

Negative-quantity transactions represent an important area for returns and cancellation analysis. Monitoring these transactions can help businesses understand potential revenue reversals.

Note: Cancelled invoices identified by an invoice number starting with 'C' and all negative-quantity transactions are separate analytical definitions.

## 5. Country-wise Sales Insights

- The United Kingdom generated the highest sales revenue.
- The dataset includes transactions from 38 countries.

**Business Insight:**

The UK is the primary market in this dataset. Country-wise revenue analysis can help businesses understand geographical sales performance and identify opportunities in other markets.

## 6. Product Performance Insights

### Top Products by Quantity Sold

| Product | Quantity Sold |
|---|---:|
| PAPER CRAFT, LITTLE BIRDIE | 80,995 |
| MEDIUM CERAMIC TOP STORAGE JAR | 78,033 |
| WORLD WAR 2 GLIDERS ASSTD DESIGNS | 55,047 |
| JUMBO BAG RED RETROSPOT | 48,478 |
| WHITE HANGING HEART T-LIGHT HOLDER | 37,895 |

### Top Products by Revenue

| Product | Revenue |
|---|---:|
| DOTCOM POSTAGE | £206,248.77 |
| REGENCY CAKESTAND 3 TIER | £174,484.74 |
| PAPER CRAFT, LITTLE BIRDIE | £168,469.60 |
| WHITE HANGING HEART T-LIGHT HOLDER | £106,292.77 |
| PARTY BUNTING | £99,504.33 |

**Business Insight:**

The product with the highest quantity sold is not necessarily the product generating the highest revenue. Businesses should analyse both quantity and revenue to understand product performance.

Note: Some high-revenue entries, such as postage and manual adjustment codes, are not regular physical products.

## 7. Monthly Sales Trend Insights

- November 2011 recorded the highest monthly revenue of £1,509,496.33.
- October 2011 generated £1,154,979.30.
- September 2011 generated £1,058,590.17.
- December 2010 generated £823,746.14.

**Business Insight:**

Sales revenue increased significantly during September, October, and November 2011. This trend may indicate stronger seasonal demand toward the end of the year.

## 8. Revenue Growth Insights

- November 2011 recorded approximately 30.69% month-over-month revenue growth.
- September 2011 recorded approximately 43.63% month-over-month revenue growth.
- December 2011 recorded approximately -57.68% month-over-month revenue growth.
- December 2011 YoY revenue growth was approximately -22.45%.

**Business Insight:**

Revenue growth analysis helps identify periods of increasing and decreasing sales performance.

Important: December 2011 data is incomplete because the dataset ends on December 9, 2011. Therefore, its monthly and yearly comparisons should not be interpreted as full-month comparisons.

## 9. Customer Analysis Insights

The customer analysis covered:

- Average Order Value for individual customers.
- Top 10 customers by revenue.
- Customer segmentation into High Value, Medium Value, and Low Value.
- Customer retention based on purchases across multiple months.
- Purchase frequency classification into Frequent, Regular, and Occasional customers.

**Business Insight:**

Customer segmentation helps businesses identify high-revenue customers, understand repeat purchasing behaviour, and develop targeted customer retention strategies.

## 10. Key Business Recommendations

1. **Improve customer data quality:** Investigate missing CustomerIDs to improve customer-level reporting.
2. **Monitor cancellations and returns:** Track negative-quantity transactions to understand revenue reversals.
3. **Focus on high-performing products:** Monitor products that generate strong sales volume and revenue.
4. **Analyse seasonal demand:** Use monthly sales trends to support inventory and sales planning.
5. **Strengthen customer retention:** Identify repeat customers and develop strategies to encourage continued purchases.
6. **Monitor customer value:** Use revenue-based segmentation to support targeted marketing campaigns.

## 11. Conclusion

This project demonstrates how SQL can be used to explore, clean, analyse, and interpret a large retail transaction dataset.

Using Microsoft SQL Server, 20 business questions were addressed through data exploration, aggregation, joins and analytical techniques, CTEs, subqueries, window functions, and date calculations.

The analysis provides insights into sales performance, product trends, revenue growth, cancellations, and customer purchasing behaviour.

---

**Tools Used:** Microsoft SQL Server, SQL Server Management Studio (SSMS)

**Dataset Source:** [UCI Online Retail Dataset](https://archive.ics.uci.edu/dataset/352/online+retail)


