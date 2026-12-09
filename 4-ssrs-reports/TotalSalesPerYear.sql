SELECT 
    d.Year,
    SUM(f.NetAmount) AS TotalSales
FROM Fact_Sales f
JOIN Dim_Date d 
    ON f.OrderDateKey = d.DateKey
GROUP BY d.Year
ORDER BY d.Year;
