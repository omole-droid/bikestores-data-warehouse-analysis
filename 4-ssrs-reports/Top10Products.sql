SELECT TOP 10
    p.ProductName,
    SUM(f.NetAmount) AS TotalSales
FROM Fact_Sales f
JOIN Dim_Product p 
    ON f.ProductKey = p.ProductKey
GROUP BY p.ProductName
ORDER BY TotalSales DESC;