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