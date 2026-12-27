SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE
        WHEN OrderDate IS NULL THEN 1
        ELSE 0
    END) AS MissingOrderDates
FROM dbo.[Project 3_Cleaned_Sales_Data];