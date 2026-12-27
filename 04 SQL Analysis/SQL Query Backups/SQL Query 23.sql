SELECT
    MIN(DiscountPct) AS MinimumDiscount,
    MAX(DiscountPct) AS MaximumDiscount,
    AVG(DiscountPct) AS AverageDiscount
FROM dbo.[Project 3_Cleaned_Sales_Data];
