CREATE PROCEDURE sp_SalesByStore
    @StoreID INT
AS
BEGIN
    SELECT 
        p.ProductName,
        p.ListPrice,
        f.StoreKey,
        SUM(f.NetAmount) AS TotalSales
    FROM Fact_Sales f
    JOIN Dim_Product p ON f.ProductKey = p.ProductKey
    WHERE f.StoreKey = @StoreID
    GROUP BY p.ProductName, p.ListPrice, f.StoreKey
    ORDER BY p.ProductName;
END;

EXEC sp_SalesByStore @StoreID = 1;
