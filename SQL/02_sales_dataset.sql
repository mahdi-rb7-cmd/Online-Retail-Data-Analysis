/*
Purpose:
- Create a reusable analytical sales view from the existing
  dbo.OnlineRetail_Combined view.
- Validate the resulting sales subset.

A row is included when:
- Invoice is not NULL.
- Invoice does not begin with C.
- Quantity is positive.
- Price is positive.
*/

USE OnlineRetail;
GO

CREATE OR ALTER VIEW dbo.OnlineRetail_Sales
AS
SELECT
    Invoice,
    StockCode,
    [Description],
    Quantity,
    InvoiceDate,
    CAST(Price AS DECIMAL(18, 4)) AS Price,
    Customer_ID,
    Country,
    CAST(
        CAST(Quantity AS DECIMAL(18, 4))
        * CAST(Price AS DECIMAL(18, 4))
        AS DECIMAL(18, 4)
    ) AS Revenue
FROM dbo.OnlineRetail_Combined
WHERE Invoice IS NOT NULL
  AND Invoice NOT LIKE 'C%'
  AND Quantity > 0
  AND Price > 0;
GO

 -- Validating the sales view

SELECT
    COUNT_BIG(*) AS TotalRows,
    SUM(Revenue) AS TotalRevenue,
    COUNT(DISTINCT Invoice) AS DistinctInvoices,
    COUNT(DISTINCT Customer_ID) AS DistinctCustomers,
    SUM(CASE WHEN [Description] IS NULL THEN 1 ELSE 0 END) AS MissingDescriptions,
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS MissingCustomerIDs,
    MIN(InvoiceDate) AS FirstInvoiceDate,
    MAX(InvoiceDate) AS LastInvoiceDate
FROM dbo.OnlineRetail_Sales;
GO


-- Basic integrity checks

-- These should be all zero if the view filter is working as intended:

SELECT
    SUM(CASE WHEN Quantity <= 0 THEN 1 ELSE 0 END) AS NonPositiveQuantityRows,
    SUM(CASE WHEN Price <= 0 THEN 1 ELSE 0 END) AS NonPositivePriceRows,
    SUM(CASE WHEN Invoice LIKE 'C%' THEN 1 ELSE 0 END) AS CancellationInvoiceRows,
    SUM(CASE WHEN Invoice IS NULL THEN 1 ELSE 0 END) AS MissingInvoiceRows
FROM dbo.OnlineRetail_Sales;
GO

-- Inspecting a small sample of the analytical sales dataset:

SELECT TOP (100)
    Invoice,
    StockCode,
    [Description],
    Quantity,
    InvoiceDate,
    Price,
    Revenue,
    Customer_ID,
    Country
FROM dbo.OnlineRetail_Sales
ORDER BY InvoiceDate;
GO

/*
Revenue here is Quantity * Price for the filtered
positive quantity and positive price records. 
*/
