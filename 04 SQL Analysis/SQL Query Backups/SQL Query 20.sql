SELECT *
FROM dbo.[Project 3_Cleaned_Sales_Data]
WHERE
    UnitsSold <= 0
    OR SalesAmount <= 0
    OR CostAmount < 0
    OR Profit < 0;