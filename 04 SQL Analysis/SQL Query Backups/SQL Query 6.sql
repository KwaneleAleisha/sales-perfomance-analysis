USE Project3_SalesAnalysis;
GO

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT OrderID) AS UniqueOrderIDs,
    SUM(CASE WHEN OrderID IS NULL THEN 1 ELSE 0 END) AS BlankOrderIDs
FROM dbo.[Project 3_Cleaned_Sales_Data];


SELECT *
FROM dbo.[Project 3_Cleaned_Sales_Data]
WHERE OrderID IS NULL;

SELECT COUNT(*) AS InvalidRows
FROM dbo.[Project 3_Cleaned_Sales_Data]
WHERE OrderID IS NULL;


DELETE FROM dbo.[Project 3_Cleaned_Sales_Data]
WHERE OrderID IS NULL;

SELECT COUNT(*) AS TotalRecords
FROM dbo.[Project 3_Cleaned_Sales_Data];