SELECT
    SalesRep,
    SUM(UnitsSold) AS TotalUnitsSold,
    SUM(SalesAmount) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY SalesRep
ORDER BY TotalSales DESC;