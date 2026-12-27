SELECT
    Region,
    Category,
    COUNT(*) AS RecordCount,
    SUM(SalesAmount) AS TotalSales
FROM dbo.[Project 3_Cleaned_Sales_Data]
WHERE Region = 'Eastern Cape'
GROUP BY Region, Category;