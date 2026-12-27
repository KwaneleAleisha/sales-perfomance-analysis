SELECT
    Category,
    SUM(SalesAmount) AS TotalSales,
    SUM(CostAmount) AS TotalCosts,
    SUM(Profit) AS TotalProfit,
    CAST(
        SUM(Profit) * 100.0 / NULLIF(SUM(SalesAmount), 0)
        AS DECIMAL(10,2)
    ) AS ProfitMarginPct
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY Category
ORDER BY ProfitMarginPct DESC;