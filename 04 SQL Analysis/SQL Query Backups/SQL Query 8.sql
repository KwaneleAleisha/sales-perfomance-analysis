SELECT
    SUM(SalesAmount) AS TotalRevenue,
    SUM(CostAmount) AS TotalCosts,
    SUM(Profit) AS TotalProfit,
    SUM(UnitsSold) AS TotalUnitsSold
FROM dbo.[Project 3_Cleaned_Sales_Data];