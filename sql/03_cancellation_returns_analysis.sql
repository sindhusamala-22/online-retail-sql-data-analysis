/*
========================================================
PROJECT: Online Retail Data Analysis
FILE: 03_cancellation_returns_analysis.sql
DATABASE: OnlineRetailDB
TABLE: OnlineRetail_Clean
TOOL: Microsoft SQL Server (SSMS)
AUTHOR: Samala Sindhu

DESCRIPTION:
Analysis of cancelled invoices and negative quantity
transactions.
========================================================
*/

USE OnlineRetailDB;
GO

-- Q6. CANCELLED INVOICE ANALYSIS
SELECT
    COUNT(*) AS CancelledInvoiceRecords,
    COUNT(DISTINCT InvoiceNo) AS UniqueCancelledInvoices,
    SUM(Quantity) AS TotalQuantity
FROM OnlineRetail_Clean
WHERE InvoiceNo LIKE 'C%';


-- Q7. NEGATIVE QUANTITY ANALYSIS
SELECT
    COUNT(*) AS TotalRecords,
    COUNT(DISTINCT InvoiceNo) AS UniqueInvoices,
    SUM(Quantity) AS TotalNegativeQuantity,
    SUM(Quantity * UnitPrice) AS TotalRevenueImpact
FROM OnlineRetail_Clean
WHERE Quantity < 0;
