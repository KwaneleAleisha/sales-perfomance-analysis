SELECT
    Region,
    Category,
    SUM(SalesAmount) AS TotalSales,
    SUM(Profit) AS TotalProfit
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY Region, Category
ORDER BY Region, TotalSales DESC;