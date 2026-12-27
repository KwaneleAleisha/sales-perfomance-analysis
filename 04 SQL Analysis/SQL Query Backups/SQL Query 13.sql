SELECT
    YEAR(OrderDate) AS SalesYear,
    MONTH(OrderDate) AS SalesMonth,
    DATENAME(MONTH, OrderDate) AS MonthName,
    SUM(SalesAmount) AS TotalSales
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY
    YEAR(OrderDate),
    MONTH(OrderDate),
    DATENAME(MONTH, OrderDate)
ORDER BY
    SalesYear,
    SalesMonth;