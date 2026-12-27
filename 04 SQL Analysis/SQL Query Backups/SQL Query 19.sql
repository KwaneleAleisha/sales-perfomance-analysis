SELECT
    OrderID,
    COUNT(*) AS NumberOfOccurrences
FROM dbo.[Project 3_Cleaned_Sales_Data]
GROUP BY OrderID
HAVING COUNT(*) > 1;