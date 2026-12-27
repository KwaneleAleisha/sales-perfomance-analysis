SELECT
    COUNT(*) AS TotalRecords,
    SUM(CASE WHEN OrderID IS NULL THEN 1 ELSE 0 END) AS MissingOrderIDs,
    SUM(CASE WHEN Region IS NULL THEN 1 ELSE 0 END) AS MissingRegions,
    SUM(CASE WHEN Product IS NULL THEN 1 ELSE 0 END) AS MissingProducts,
    SUM(CASE WHEN Category IS NULL THEN 1 ELSE 0 END) AS MissingCategories
FROM dbo.[Project 3_Cleaned_Sales_Data];