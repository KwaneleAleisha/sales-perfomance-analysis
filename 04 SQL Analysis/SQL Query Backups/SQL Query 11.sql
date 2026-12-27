SELECT
    Product,
    SUM(UnitsSold) AS TotalUnitsSold,
    SUM(SalesAmount) AS TotalSales
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY Product
ORDER BY TotalSales DESC;