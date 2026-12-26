/*
========================================================
PROJECT: Online Retail Data Analysis
FILE: 05_product_analysis.sql
DATABASE: OnlineRetailDB
TABLE: OnlineRetail_Clean
TOOL: Microsoft SQL Server (SSMS)
AUTHOR: Samala Sindhu

DESCRIPTION:
Product performance analysis based on quantity sold
and total sales revenue.
========================================================
*/

USE OnlineRetailDB;
GO

-- Q10. TOP 10 BEST-SELLING PRODUCTS BY QUANTITY

SELECT TOP 10
    StockCode,
    Description,
    SUM(Quantity) AS TotalQuantitySold,
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM OnlineRetail_Clean
WHERE Quantity > 0
GROUP BY StockCode, Description
ORDER BY TotalQuantitySold DESC;


-- Q11. TOP 10 PRODUCTS BY REVENUE

SELECT TOP 10
    StockCode,
    Description,
    SUM(Quantity) AS TotalQuantitySold,
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM OnlineRetail_Clean
WHERE Quantity > 0
GROUP BY StockCode, Description
ORDER BY TotalRevenue DESC;
