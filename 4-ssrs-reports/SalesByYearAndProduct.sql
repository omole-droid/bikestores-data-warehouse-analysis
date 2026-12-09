CREATE PROCEDURE sp_SalesByYear
AS
BEGIN
    SELECT 
        d.Year,
        p.ProductName,
        SUM(f.NetAmount) AS TotalSales
    FROM Fact_Sales f
    JOIN Dim_Product p ON f.ProductKey = p.ProductKey
    JOIN Dim_Date d ON f.OrderDateKey = d.DateKey
    GROUP BY d.Year, p.ProductName;
END;

EXEC sp_SalesByYear;