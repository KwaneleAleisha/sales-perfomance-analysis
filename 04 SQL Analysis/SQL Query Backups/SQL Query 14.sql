SELECT
    Category,
    SUM(UnitsSold) AS TotalUnitsSold,
    SUM(SalesAmount) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY Category
ORDER BY TotalSales DESC;