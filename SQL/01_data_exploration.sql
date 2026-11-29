/*
Purpose:
- Validate the existing combined dataset.
- Profile the original first worksheet.
- Investigate missing values, cancellations, negative quantities,
  zero-price records, and missing product descriptions.
*/

USE OnlineRetail;
GO

SET NOCOUNT ON;
GO

 -- Validate the combined dataset

SELECT
    COUNT_BIG(*) AS TotalRows,
    MIN(InvoiceDate) AS FirstInvoiceDate,
    MAX(InvoiceDate) AS LastInvoiceDate
FROM dbo.OnlineRetail_Combined;
GO


SELECT TOP (100)
    Invoice,
    StockCode,
    [Description],
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID,
    Country
FROM dbo.OnlineRetail_Combined
ORDER BY InvoiceDate;
GO


-- These results describe online_retail_II only, not the combined dataset.

SELECT
    COUNT_BIG(*) AS TotalRows,
    MIN(InvoiceDate) AS FirstInvoiceDate,
    MAX(InvoiceDate) AS LastInvoiceDate,
    MIN(Quantity) AS MinQuantity,
    MAX(Quantity) AS MaxQuantity,
    MIN(Price) AS MinPrice,
    MAX(Price) AS MaxPrice
FROM dbo.online_retail_II;
GO

SELECT
    COUNT_BIG(*) AS TotalRows,
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS MissingCustomerID,
    SUM(CASE WHEN [Description] IS NULL THEN 1 ELSE 0 END) AS MissingDescription,
    SUM(CASE WHEN Price IS NULL THEN 1 ELSE 0 END) AS MissingPrice,
    SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END) AS MissingInvoiceDate,
    SUM(CASE WHEN StockCode IS NULL THEN 1 ELSE 0 END) AS MissingStockCode,
    SUM(CASE WHEN Invoice IS NULL THEN 1 ELSE 0 END) AS MissingInvoice
FROM dbo.online_retail_II;
GO

SELECT
    SUM(CASE WHEN Quantity < 0 THEN 1 ELSE 0 END) AS NegativeQuantityRows,
    SUM(CASE WHEN Quantity = 0 THEN 1 ELSE 0 END) AS ZeroQuantityRows,
    SUM(CASE WHEN Price < 0 THEN 1 ELSE 0 END) AS NegativePriceRows,
    SUM(CASE WHEN Price = 0 THEN 1 ELSE 0 END) AS ZeroPriceRows
FROM dbo.online_retail_II;
GO


SELECT
    COUNT_BIG(*) AS TotalRows,
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS MissingCustomerID,
    SUM(CASE WHEN [Description] IS NULL THEN 1 ELSE 0 END) AS MissingDescription,
    SUM(CASE WHEN Price IS NULL THEN 1 ELSE 0 END) AS MissingPrice,
    SUM(CASE WHEN InvoiceDate IS NULL THEN 1 ELSE 0 END) AS MissingInvoiceDate,
    SUM(CASE WHEN StockCode IS NULL THEN 1 ELSE 0 END) AS MissingStockCode,
    SUM(CASE WHEN Invoice IS NULL THEN 1 ELSE 0 END) AS MissingInvoice
FROM dbo.OnlineRetail_Combined;
GO

SELECT
    SUM(CASE WHEN Quantity < 0 THEN 1 ELSE 0 END) AS NegativeQuantityRows,
    SUM(CASE WHEN Quantity = 0 THEN 1 ELSE 0 END) AS ZeroQuantityRows,
    SUM(CASE WHEN Price < 0 THEN 1 ELSE 0 END) AS NegativePriceRows,
    SUM(CASE WHEN Price = 0 THEN 1 ELSE 0 END) AS ZeroPriceRows
FROM dbo.OnlineRetail_Combined;
GO


-- Investigating negative quantities and cancellation invoices:

SELECT
    CASE
        WHEN Invoice LIKE 'C%' THEN 'Cancellation invoice'
        ELSE 'Negative quantity, non-C invoice'
    END AS TransactionGroup,
    COUNT_BIG(*) AS RowsCount,
    COUNT(DISTINCT Invoice) AS DistinctInvoiceCount,
    SUM(Quantity) AS TotalQuantity,
    SUM(
        CAST(Quantity AS DECIMAL(18, 4))
        * CAST(Price AS DECIMAL(18, 4))
    ) AS ExtendedValue
FROM dbo.OnlineRetail_Combined
WHERE Quantity < 0
GROUP BY
    CASE
        WHEN Invoice LIKE 'C%' THEN 'Cancellation invoice'
        ELSE 'Negative quantity, non-C invoice'
    END;
GO

-- Inspecting a sample of negative quantity rows not marked with a C invoice:

SELECT TOP (100)
    Invoice,
    StockCode,
    [Description],
    Quantity,
    Price,
    CAST(Quantity AS DECIMAL(18, 4))
        * CAST(Price AS DECIMAL(18, 4)) AS LineValue,
    Customer_ID,
    Country
FROM dbo.OnlineRetail_Combined
WHERE Quantity < 0
  AND (Invoice NOT LIKE 'C%' OR Invoice IS NULL)
ORDER BY ABS(
    CAST(Quantity AS DECIMAL(18, 4))
    * CAST(Price AS DECIMAL(18, 4))
) DESC;
GO

-- Reviewing the descriptions associated with non-C negative quantities:

SELECT
    COALESCE([Description], '[NULL]') AS DescriptionLabel,
    COUNT_BIG(*) AS RowsCount,
    SUM(Quantity) AS TotalQuantity
FROM dbo.OnlineRetail_Combined
WHERE Quantity < 0
  AND (Invoice NOT LIKE 'C%' OR Invoice IS NULL)
GROUP BY [Description]
ORDER BY COUNT_BIG(*) DESC;
GO


-- Investigating zero price records:

SELECT
    COUNT_BIG(*) AS ZeroPriceRows,
    SUM(Quantity) AS TotalQuantity,
    SUM(CASE WHEN Quantity < 0 THEN 1 ELSE 0 END) AS NegativeQuantityRows,
    SUM(CASE WHEN Quantity > 0 THEN 1 ELSE 0 END) AS PositiveQuantityRows,
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS MissingCustomerIDRows
FROM dbo.OnlineRetail_Combined
WHERE Price = 0;
GO

SELECT
    COALESCE([Description], '[NULL]') AS DescriptionLabel,
    COUNT_BIG(*) AS RowsCount,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT Invoice) AS DistinctInvoiceCount,
    SUM(CASE WHEN Quantity < 0 THEN 1 ELSE 0 END) AS NegativeQuantityRows,
    SUM(CASE WHEN Customer_ID IS NULL THEN 1 ELSE 0 END) AS MissingCustomerIDRows
FROM dbo.OnlineRetail_Combined
WHERE Price = 0
GROUP BY [Description]
ORDER BY COUNT_BIG(*) DESC;
GO

-- Focusing on positive quantity, zero price records with missing descriptions:

SELECT
    COUNT_BIG(*) AS RowsCount,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT Invoice) AS DistinctInvoiceCount
FROM dbo.OnlineRetail_Combined
WHERE Quantity > 0
  AND Price = 0
  AND [Description] IS NULL;
GO

SELECT
    Country,
    COUNT_BIG(*) AS RowsCount,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT Invoice) AS DistinctInvoiceCount
FROM dbo.OnlineRetail_Combined
WHERE Quantity > 0
  AND Price = 0
  AND [Description] IS NULL
GROUP BY Country
ORDER BY COUNT_BIG(*) DESC;
GO

-- Inspecting a sample of these records in date order:

SELECT TOP (100)
    Invoice,
    StockCode,
    Quantity,
    InvoiceDate,
    Price,
    Customer_ID,
    Country
FROM dbo.OnlineRetail_Combined
WHERE Quantity > 0
  AND Price = 0
  AND [Description] IS NULL
ORDER BY InvoiceDate;
GO


-- Cheching whether missing descriptions can be recovered by StockCode.

WITH MissingDesc AS (
    SELECT
        StockCode,
        COUNT_BIG(*) AS MissingRows,
        SUM(Quantity) AS TotalQuantity
    FROM dbo.OnlineRetail_Combined
    WHERE Quantity > 0
      AND Price = 0
      AND [Description] IS NULL
    GROUP BY StockCode
),
KnownDesc AS (
    SELECT
        StockCode,
        COUNT(DISTINCT [Description]) AS DescriptionVariants,
        MIN([Description]) AS KnownDescription
    FROM dbo.OnlineRetail_Combined
    WHERE [Description] IS NOT NULL
    GROUP BY StockCode
)
SELECT
    COUNT(*) AS UniqueStockCodes,
    SUM(m.MissingRows) AS TotalMissingRows,
    SUM(CASE WHEN COALESCE(k.DescriptionVariants, 0) = 1
             THEN m.MissingRows ELSE 0 END) AS RowsWithOneKnownDescription,
    SUM(CASE WHEN k.DescriptionVariants > 1
             THEN m.MissingRows ELSE 0 END) AS RowsWithMultipleKnownDescriptions,
    SUM(CASE WHEN k.DescriptionVariants IS NULL
             THEN m.MissingRows ELSE 0 END) AS RowsWithNoKnownDescription
FROM MissingDesc AS m
LEFT JOIN KnownDesc AS k
    ON m.StockCode = k.StockCode;
GO


-- Inspecting examples of stock codes with multiple known descriptions.

SELECT TOP (100)
    StockCode,
    COUNT(DISTINCT [Description]) AS DescriptionVariants
FROM dbo.OnlineRetail_Combined
WHERE [Description] IS NOT NULL
GROUP BY StockCode
HAVING COUNT(DISTINCT [Description]) > 1
ORDER BY COUNT(DISTINCT [Description]) DESC, StockCode;
GO

/*
Exploration decision:
No source rows are deleted or overwritten by this script.
Missing descriptions, cancellations, zero price records, and
non-cancellation negative quantities require explicit analytical
handling rather than blanket deletion.
We delete none of the rows for now.
*/
