/*
========================================================
PROJECT: Online Retail Data Analysis
FILE: 01_data_exploration.sql
DATABASE: OnlineRetailDB
TABLE: OnlineRetail_Clean
TOOL: Microsoft SQL Server (SSMS)
AUTHOR: Samala Sindhu

DESCRIPTION:
Data exploration, date range analysis, and
missing-value analysis.
========================================================
*/

USE OnlineRetailDB;
GO


-- ======================================================
-- Q1. BASIC DATA EXPLORATION
-- Find total records, unique invoices, customers,
-- products, and countries.
-- ======================================================

SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT InvoiceNo) AS UniqueInvoiceNos,
    COUNT(DISTINCT CustomerID) AS UniqueCustomerIDs,
    COUNT(DISTINCT StockCode) AS UniqueProducts,
    COUNT(DISTINCT Country) AS UniqueCountries
FROM OnlineRetail_Clean;


-- ======================================================
-- Q2. DATE RANGE ANALYSIS
-- Find earliest order date, latest order date,
-- and total number of days between them.
-- ======================================================

WITH EarlyLatest AS
(
    SELECT
        MIN(InvoiceDate) AS EarliestOrderDate,
        MAX(InvoiceDate) AS LatestOrderDate
    FROM OnlineRetail_Clean
)
SELECT
    EarliestOrderDate,
    LatestOrderDate,
    DATEDIFF(DAY, EarliestOrderDate, LatestOrderDate)
        AS NoOfDays
FROM EarlyLatest;


-- ======================================================
-- Q3. MISSING VALUES ANALYSIS
-- Find the number of NULL values in important columns.
-- ======================================================

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN Description IS NULL THEN 1 ELSE 0 END)
        AS DescriptionMissingValues,
    SUM(CASE WHEN CustomerID IS NULL THEN 1 ELSE 0 END)
        AS CustomerIDMissingValues,
    SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END)
        AS InvoiceDateMissingValues,
    SUM(CASE WHEN UnitPrice IS NULL THEN 1 ELSE 0 END)
        AS UnitPriceMissingValues,
    SUM(CASE WHEN Country IS NULL THEN 1 ELSE 0 END)
        AS CountryMissingValues
FROM OnlineRetail_Clean;
```