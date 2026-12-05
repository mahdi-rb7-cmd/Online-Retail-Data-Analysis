
USE OnlineRetail;
GO

-- Q1: How did sales revenue and order volume evolve over time?

CREATE OR ALTER VIEW dbo.Monthly_Sales AS
SELECT
    YEAR(InvoiceDate) AS SalesYear,
    MONTH(InvoiceDate) AS SalesMonth,
    SUM(Quantity * Price) AS TotalRevenue,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT Invoice) AS TotalOrders,
    COUNT(DISTINCT [Customer_ID]) AS UniqueCustomers
FROM dbo.OnlineRetail_Sales
GROUP BY
    YEAR(InvoiceDate),
    MONTH(InvoiceDate);
GO


SELECT *
FROM dbo.Monthly_Sales
ORDER BY SalesYear, SalesMonth;
GO


-- Q2: Which countries generate the most sales?

CREATE OR ALTER VIEW dbo.Country_Sales AS
SELECT
    Country,
    SUM(Quantity * Price) AS TotalRevenue,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT Invoice) AS TotalOrders,
    COUNT(DISTINCT [Customer_ID]) AS UniqueCustomers
FROM dbo.OnlineRetail_Sales
GROUP BY Country;
GO


SELECT *
FROM dbo.Country_Sales
ORDER BY TotalRevenue DESC;
GO


-- Q3: Which products generate the most revenue and sell the highest quantities?

CREATE OR ALTER VIEW dbo.Product_Sales AS
SELECT
    StockCode,
    Description,
    SUM(Quantity) AS TotalQuantitySold,
    SUM(Quantity * Price) AS TotalRevenue,
    COUNT(DISTINCT Invoice) AS TotalOrders
FROM dbo.OnlineRetail_Sales
GROUP BY
    StockCode,
    Description;
GO

SELECT TOP 20 *
FROM dbo.Product_Sales
ORDER BY TotalRevenue DESC;
GO



-- Q4: Which customers generate the most revenue and place the most orders?

CREATE OR ALTER VIEW dbo.Customer_Sales AS
SELECT
    [Customer_ID] AS CustomerID,
    SUM(Quantity * Price) AS TotalRevenue,
    SUM(Quantity) AS TotalQuantity,
    COUNT(DISTINCT Invoice) AS TotalOrders,
    MIN(InvoiceDate) AS FirstPurchase,
    MAX(InvoiceDate) AS LastPurchase
FROM dbo.OnlineRetail_Sales
WHERE [Customer_ID] IS NOT NULL
GROUP BY [Customer_ID];
GO

SELECT TOP 20 *
FROM dbo.Customer_Sales
ORDER BY TotalRevenue DESC;
GO


-- Q5: What is the purchasing behavior of customers at invoice level?

CREATE OR ALTER VIEW dbo.Customer_Orders AS
SELECT
    [Customer_ID] AS CustomerID,
    Invoice,
    MIN(InvoiceDate) AS OrderDate,
    SUM(Quantity * Price) AS OrderRevenue,
    SUM(Quantity) AS TotalQuantity,
    COUNT(*) AS TotalLineItems
FROM dbo.OnlineRetail_Sales
WHERE [Customer_ID] IS NOT NULL
GROUP BY
    [Customer_ID],
    Invoice;
GO

SELECT TOP 20 *
FROM dbo.Customer_Orders
ORDER BY OrderRevenue DESC;
