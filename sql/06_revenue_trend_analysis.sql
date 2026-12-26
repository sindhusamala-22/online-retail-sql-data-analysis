/*
========================================================
PROJECT: Online Retail Data Analysis
FILE: 06_revenue_trend_analysis.sql
DATABASE: OnlineRetailDB
TABLE: OnlineRetail_Clean
TOOL: Microsoft SQL Server (SSMS)
AUTHOR: Samala Sindhu

DESCRIPTION:
Monthly sales trends, month-over-month revenue growth,
and year-over-year revenue growth analysis.
========================================================
*/

USE OnlineRetailDB;
GO


-- Q12. MONTHLY SALES TREND ANALYSIS

SELECT
    YEAR(InvoiceDate) AS OrderYear,
    MONTH(InvoiceDate) AS OrderMonth,
    COUNT(*) AS TotalSalesRecords,
    COUNT(DISTINCT InvoiceNo) AS UniqueInvoices,
    SUM(Quantity) AS TotalQuantitySold,
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM OnlineRetail_Clean
WHERE Quantity > 0
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate)
ORDER BY
    OrderYear,
    OrderMonth;


/*
BUSINESS INSIGHTS:
1. November 2011 generated the highest revenue:
   £1,509,496.33.
2. October 2011 generated £1,154,979.30.
3. September 2011 generated £1,058,590.17.
4. December 2010 generated £823,746.14.

Note: December 2011 is incomplete because the dataset
ends on December 9, 2011.
*/


-- Q13. MONTH-OVER-MONTH (MoM) REVENUE GROWTH

WITH Monthly AS
(
    SELECT
        YEAR(InvoiceDate) AS OrderYear,
        MONTH(InvoiceDate) AS OrderMonth,
        SUM(Quantity * UnitPrice) AS MonthlyRevenue
    FROM OnlineRetail_Clean
    WHERE Quantity > 0
    GROUP BY
        YEAR(InvoiceDate),
        MONTH(InvoiceDate)
),
Previous AS
(
    SELECT
        OrderYear,
        OrderMonth,
        MonthlyRevenue,
        LAG(MonthlyRevenue) OVER
        (
            ORDER BY OrderYear, OrderMonth
        ) AS PreviousMonthRevenue
    FROM Monthly
),
GrowthPercent AS
(
    SELECT
        OrderYear,
        OrderMonth,
        MonthlyRevenue,
        PreviousMonthRevenue,
        CAST(
            (MonthlyRevenue - PreviousMonthRevenue) * 100.0
            / NULLIF(PreviousMonthRevenue, 0)
            AS DECIMAL(10,2)
        ) AS MoMGrowthPercentage
    FROM Previous
)
SELECT *
FROM GrowthPercent
ORDER BY OrderYear, OrderMonth;


/*
BUSINESS INSIGHT:
December 2011 shows a decline of approximately 57.68%.
However, December 2011 is incomplete, so this should
not be interpreted as a full-month performance decline.
*/


-- Q14. YEAR-OVER-YEAR (YoY) REVENUE GROWTH

WITH Monthly AS
(
    SELECT
        YEAR(InvoiceDate) AS OrderYear,
        MONTH(InvoiceDate) AS OrderMonth,
        SUM(Quantity * UnitPrice) AS MonthlyRevenue
    FROM OnlineRetail_Clean
    WHERE Quantity > 0
    GROUP BY
        YEAR(InvoiceDate),
        MONTH(InvoiceDate)
),
Previous AS
(
    SELECT
        OrderYear,
        OrderMonth,
        MonthlyRevenue,
        LAG(MonthlyRevenue, 12) OVER
        (
            ORDER BY OrderYear, OrderMonth
        ) AS PreviousYearRevenue
    FROM Monthly
),
GrowthPercent AS
(
    SELECT
        OrderYear,
        OrderMonth,
        MonthlyRevenue,
        PreviousYearRevenue,
        CAST(
            (MonthlyRevenue - PreviousYearRevenue) * 100.0
            / NULLIF(PreviousYearRevenue, 0)
            AS DECIMAL(10,2)
        ) AS YoYGrowthPercentage
    FROM Previous
)
SELECT *
FROM GrowthPercent
ORDER BY OrderYear, OrderMonth;


/*
BUSINESS INSIGHT:
December 2011 YoY revenue growth is approximately -22.45%.

Caution: December 2011 is incomplete, so this is not
a like-for-like full-month comparison.
*/
