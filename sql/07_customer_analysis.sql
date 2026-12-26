/*
========================================================
PROJECT: Online Retail Data Analysis
FILE: 07_customer_analysis.sql
DATABASE: OnlineRetailDB
TABLE: OnlineRetail_Clean
TOOL: Microsoft SQL Server (SSMS)
AUTHOR: Samala Sindhu

DESCRIPTION:
Customer purchase behaviour, average order value,
revenue ranking, customer segmentation, retention,
and purchase frequency analysis.
========================================================
*/

USE OnlineRetailDB;
GO


-- Q15. AVERAGE ORDER VALUE (AOV)

WITH InvoiceRevenue AS
(
    SELECT
        InvoiceNo,
        SUM(Quantity * UnitPrice) AS InvoiceTotal
    FROM OnlineRetail_Clean
    WHERE Quantity > 0
    GROUP BY InvoiceNo
),
AOV AS
(
    SELECT
        SUM(InvoiceTotal) AS TotalRevenue,
        COUNT(*) AS UniqueInvoices,
        CAST(AVG(InvoiceTotal) AS DECIMAL(10,2))
            AS AverageOrderValue
    FROM InvoiceRevenue
)
SELECT *
FROM AOV;


/*
BUSINESS INSIGHT:
Average Order Value = £513.54
*/


-- Q16. CUSTOMER PURCHASE ANALYSIS

WITH Customer AS
(
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS TotalOrders,
        SUM(Quantity) AS TotalQuantityPurchased,
        SUM(Quantity * UnitPrice) AS TotalRevenue
    FROM OnlineRetail_Clean
    WHERE Quantity > 0
      AND CustomerID IS NOT NULL
    GROUP BY CustomerID
),
AOV AS
(
    SELECT
        CustomerID,
        TotalOrders,
        TotalQuantityPurchased,
        TotalRevenue,
        CAST(
            TotalRevenue / NULLIF(TotalOrders, 0)
            AS DECIMAL(10,2)
        ) AS AverageOrderValue
    FROM Customer
)
SELECT *
FROM AOV
ORDER BY TotalRevenue DESC;


-- Q17. TOP 10 CUSTOMERS BY REVENUE

WITH Customer AS
(
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS TotalOrders,
        SUM(Quantity) AS TotalQuantityPurchased,
        SUM(Quantity * UnitPrice) AS TotalRevenue
    FROM OnlineRetail_Clean
    WHERE Quantity > 0
      AND CustomerID IS NOT NULL
    GROUP BY CustomerID
),
AOV AS
(
    SELECT
        CustomerID,
        TotalOrders,
        TotalQuantityPurchased,
        TotalRevenue,
        CAST(
            TotalRevenue / NULLIF(TotalOrders, 0)
            AS DECIMAL(10,2)
        ) AS AverageOrderValue
    FROM Customer
),
CustomerRank AS
(
    SELECT
        CustomerID,
        TotalOrders,
        TotalQuantityPurchased,
        TotalRevenue,
        AverageOrderValue,
        DENSE_RANK() OVER
        (
            ORDER BY TotalRevenue DESC
        ) AS CustomerRank
    FROM AOV
)
SELECT TOP 10 *
FROM CustomerRank
ORDER BY CustomerRank, CustomerID;


-- Q18. CUSTOMER SEGMENTATION BY REVENUE

WITH Customer AS
(
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS TotalOrders,
        SUM(Quantity * UnitPrice) AS TotalRevenue
    FROM OnlineRetail_Clean
    WHERE Quantity > 0
      AND CustomerID IS NOT NULL
    GROUP BY CustomerID
),
CustomerSegment AS
(
    SELECT
        CustomerID,
        TotalOrders,
        TotalRevenue,
        CASE
            WHEN TotalRevenue > 5000 THEN 'High Value'
            WHEN TotalRevenue BETWEEN 1000 AND 5000
                THEN 'Medium Value'
            WHEN TotalRevenue < 1000 THEN 'Low Value'
        END AS CustomerSegment
    FROM Customer
)
SELECT *
FROM CustomerSegment
ORDER BY TotalRevenue DESC;


-- Q19. CUSTOMER RETENTION ANALYSIS

SELECT
    CustomerID,
    COUNT(DISTINCT InvoiceNo) AS TotalOrders,
    COUNT(DISTINCT
        DATEFROMPARTS(YEAR(InvoiceDate), MONTH(InvoiceDate), 1)
    ) AS ActiveMonths,
    SUM(Quantity * UnitPrice) AS TotalRevenue
FROM OnlineRetail_Clean
WHERE CustomerID IS NOT NULL
  AND Quantity > 0
GROUP BY CustomerID
HAVING COUNT(DISTINCT
    DATEFROMPARTS(YEAR(InvoiceDate), MONTH(InvoiceDate), 1)
) > 1
ORDER BY ActiveMonths DESC, TotalRevenue DESC;


-- Q20. CUSTOMER PURCHASE FREQUENCY

WITH Orders AS
(
    SELECT
        CustomerID,
        COUNT(DISTINCT InvoiceNo) AS TotalOrders
    FROM OnlineRetail_Clean
    WHERE CustomerID IS NOT NULL
      AND Quantity > 0
    GROUP BY CustomerID
),
Frequency AS
(
    SELECT
        CustomerID,
        TotalOrders,
        CASE
            WHEN TotalOrders > 10 THEN 'Frequent'
            WHEN TotalOrders BETWEEN 5 AND 10 THEN 'Regular'
            WHEN TotalOrders < 5 THEN 'Occasional'
        END AS PurchaseFrequency
    FROM Orders
)
SELECT *
FROM Frequency
ORDER BY TotalOrders DESC;
