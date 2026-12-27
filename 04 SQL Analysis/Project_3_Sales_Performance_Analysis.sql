/*
PROJECT 3: SALES PERFORMANCE AND BUSINESS INSIGHTS ANALYSIS
Database: Project3_SalesAnalysis
Table: dbo.[Project 3_Cleaned_Sales_Data]

Purpose:
Sales performance analysis, profitability analysis,
regional comparisons and data-quality validation.

Tools:
Microsoft SQL Server Management Studio
*/

/* ==========================================
   SECTION 1: OVERALL SALES PERFORMANCE
   ========================================== */

SELECT
    SUM(SalesAmount) AS TotalRevenue,
    SUM(CostAmount) AS TotalCosts,
    SUM(Profit) AS TotalProfit,
    SUM(UnitsSold) AS TotalUnitsSold
FROM dbo.[Project 3_Cleaned_Sales_Data];


/* ==========================================
   SECTION 2: SALES PERFORMANCE BY REGION
   ========================================== */

SELECT
    Region,
    SUM(SalesAmount) AS TotalRevenue,
    SUM(Profit) AS TotalProfit
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY Region
ORDER BY TotalRevenue DESC;

/* ==========================================
   SECTION 3: PRODUCT PERFORMANCE
   ========================================== */

SELECT
    Product,
    SUM(UnitsSold) AS TotalUnitsSold,
    SUM(SalesAmount) AS TotalRevenue,
    SUM(Profit) AS TotalProfit
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY Product
ORDER BY TotalRevenue DESC;

/* ==========================================
   SECTION 4: SALES REPRESENTATIVE PERFORMANCE
   ========================================== */

SELECT
    SalesRep,
    SUM(UnitsSold) AS TotalUnitsSold,
    SUM(SalesAmount) AS TotalRevenue,
    SUM(Profit) AS TotalProfit
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY SalesRep
ORDER BY TotalRevenue DESC;

/* ==========================================
   SECTION 5: MONTHLY SALES ANALYSIS
   ========================================== */

SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    COUNT(*) AS NumberOfOrders,
    SUM(SalesAmount) AS MonthlyRevenue
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate)
ORDER BY
    SalesYear,
    SalesMonth;

    /* ==========================================
   SECTION 6: CATEGORY PERFORMANCE
   ========================================== */

SELECT
    Category,
    SUM(UnitsSold) AS TotalUnitsSold,
    SUM(SalesAmount) AS TotalRevenue,
    SUM(Profit) AS TotalProfit
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY Category
ORDER BY TotalRevenue DESC;

/* ==========================================
   SECTION 7: PROFITABILITY ANALYSIS
   ========================================== */

SELECT
    Category,
    SUM(SalesAmount) AS TotalSales,
    SUM(CostAmount) AS TotalCosts,
    SUM(Profit) AS TotalProfit,
    CAST(
        SUM(Profit) * 100.0 / NULLIF(SUM(SalesAmount), 0)
        AS DECIMAL(10,2)
    ) AS ProfitMarginPercentage
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY Category
ORDER BY ProfitMarginPercentage DESC;

/* ==========================================
   SECTION 8: REGIONAL AND CATEGORY ANALYSIS
   ========================================== */

SELECT
    Region,
    Category,
    COUNT(*) AS NumberOfRecords,
    SUM(SalesAmount) AS TotalRevenue,
    SUM(Profit) AS TotalProfit
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY
    Region,
    Category
ORDER BY
    Region,
    TotalRevenue DESC;

    /* ==========================================
   SECTION 9: DATA QUALITY - MISSING VALUES
   ========================================== */

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN OrderID IS NULL THEN 1 ELSE 0 END) AS MissingOrderIDs,
    SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS MissingRegions,
    SUM(CASE WHEN Product IS NULL THEN 1 ELSE 0 END) AS MissingProducts,
    SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS MissingCategories,
    SUM(CASE WHEN OrderDate IS NULL THEN 1 ELSE 0 END) AS MissingOrderDates
FROM dbo.[Project 3_Cleaned_Sales_Data];

/* ==========================================
   SECTION 10: DUPLICATE RECORDS VALIDATION
   ========================================== */

SELECT
    OrderID,
    OrderDate,
    Region,
    SalesRep,
    Product,
    Category,
    UnitsSold,
    UnitPrice,
    DiscountPct,
    SalesAmount,
    CostAmount,
    Profit,
    COUNT(*) AS NumberOfOccurrences
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY
    OrderID,
    OrderDate,
    Region,
    SalesRep,
    Product,
    Category,
    UnitsSold,
    UnitPrice,
    DiscountPct,
    SalesAmount,
    CostAmount,
    Profit
HAVING COUNT(*) > 1;

/* ==========================================
   SECTION 11: SALES AND PROFIT VALIDATION
   ========================================== */

SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE
        WHEN ABS((SalesAmount - CostAmount) - Profit) > 0.01
        THEN 1
        ELSE 0
    END) AS IncorrectProfitRecords
FROM dbo.[Project 3_Cleaned_Sales_Data];

/* ==========================================
   SECTION 12: ORDER DATE AND DISCOUNT ANALYSIS
   ========================================== */

-- Order date range
SELECT
    MIN(OrderDate) AS FirstOrderDate,
    MAX(OrderDate) AS LastOrderDate,
    COUNT(DISTINCT OrderDate) AS UniqueOrderDates
FROM dbo.[Project 3_Cleaned_Sales_Data];


-- Discount analysis
SELECT
    MIN(DiscountPct) AS MinimumDiscount,
    MAX(DiscountPct) AS MaximumDiscount,
    AVG(DiscountPct) AS AverageDiscount
FROM dbo.[Project 3_Cleaned_Sales_Data];