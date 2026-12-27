SELECT
    MIN(OrderDate) AS FirstOrderDate,
    MAX(OrderDate) AS LastOrderDate,
    COUNT(DISTINCT OrderDate) AS UniqueOrderDates
FROM dbo.[Project 3_Cleaned_Sales_Data];