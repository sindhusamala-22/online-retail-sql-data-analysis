/*
========================================================
PROJECT: Online Retail Data Analysis
FILE: 04_sales_analysis.sql
DATABASE: OnlineRetailDB
TABLE: OnlineRetail_Clean
TOOL: Microsoft SQL Server (SSMS)
AUTHOR: Samala Sindhu

DESCRIPTION:
Overall sales revenue and country-wise sales performance.
========================================================
*/

USE OnlineRetailDB;
GO

-- Q8. CALCULATE TOTAL SALES REVENUE

SELECT
    COUNT(*) AS TotalSalesRecords,
    COUNT(DISTINCT InvoiceNo) AS UniqueSalesInvoices,
    SUM(Quantity) AS TotalQuantitySold,
    SUM(Quantity * UnitPrice) AS TotalSalesRevenue
FROM OnlineRetail_Clean
WHERE Quantity > 0;


-- Q9. COUNTRY-WISE SALES ANALYSIS

SELECT
    Country,
    COUNT(*) AS TotalSalesRecords,
    COUNT(DISTINCT InvoiceNo) AS UniqueInvoices,
    SUM(Quantity) AS TotalQuantitySold,
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM OnlineRetail_Clean
WHERE Quantity > 0
GROUP BY Country
ORDER BY TotalRevenue DESC;
