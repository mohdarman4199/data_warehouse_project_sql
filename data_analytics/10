-- Which categories contribute the most to overall sales?
WITH CateogryContribution AS
(SELECT
p.Category,
SUM(f.Sales_Amount) AS TotalSalesByCat
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON f.Product_Key = p.Product_Key
GROUP BY Category)
SELECT
Category,
TotalSalesByCat,
SUM(TotalSalesByCat) OVER() TotalSales,
CONCAT(ROUND((CAST(TotalSalesByCat AS FLOAT) / SUM(TotalSalesByCat) OVER())*100, 2), '%') AS Percentage
FROM CateogryContribution
ORDER BY TotalSalesByCat DESC
