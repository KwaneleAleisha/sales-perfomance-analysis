CREATE TABLE SalesData (
    OrderID INT,
    OrderDate DATE,
    Region VARCHAR(50),
    SalesRep VARCHAR(100),
    Product VARCHAR(100),
    Category VARCHAR(100),
    UnitsSold INT,
    UnitPrice DECIMAL(12,2),
    DiscountPct DECIMAL(5,2),
    SalesAmount DECIMAL(12,2),
    CostAmount DECIMAL(12,2),
    Profit DECIMAL(12,2)
);
GO