/*
========================================================
PROJECT: Online Retail Data Analysis
FILE: 02_data_quality_analysis.sql
DATABASE: OnlineRetailDB
TABLE: OnlineRetail_Clean
TOOL: Microsoft SQL Server (SSMS)
AUTHOR: Samala Sindhu

DESCRIPTION:
Duplicate transaction identification and analysis.
========================================================
*/

USE OnlineRetailDB;
GO


-- ======================================================
-- Q4. DUPLICATE RECORDS ANALYSIS
-- Identify duplicate transaction groups based on:
-- InvoiceNo, StockCode, Quantity, InvoiceDate,
-- UnitPrice, CustomerID.
-- ======================================================

SELECT
    InvoiceNo,
    StockCode,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID,
    COUNT(*) AS DuplicateCount
FROM OnlineRetail_Clean
GROUP BY
    InvoiceNo,
    StockCode,
    Quantity,
    InvoiceDate,
    UnitPrice,
    CustomerID
HAVING COUNT(*) > 1;


-- ======================================================
-- Q5. TOTAL EXTRA DUPLICATE RECORDS
-- Calculate extra records beyond one record per
-- duplicate group.
-- ======================================================

WITH DuplicateGroups AS
(
    SELECT
        COUNT(*) AS DuplicateCount
    FROM OnlineRetail_Clean
    GROUP BY
        InvoiceNo,
        StockCode,
        Quantity,
        InvoiceDate,
        UnitPrice,
        CustomerID
    HAVING COUNT(*) > 1
)
SELECT
    SUM(DuplicateCount - 1) AS ExtraDuplicateRecords
FROM DuplicateGroups;
