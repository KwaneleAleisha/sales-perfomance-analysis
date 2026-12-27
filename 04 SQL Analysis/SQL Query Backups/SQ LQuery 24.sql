SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE
        WHEN ABS((SalesAmount - CostAmount) - Profit) > 0.01
        THEN 1
        ELSE 0
    END) AS IncorrectProfitRecords
FROM dbo.[Project 3_Cleaned_Sales_Data];