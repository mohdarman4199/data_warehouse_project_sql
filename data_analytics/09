/* Analyze the yearly performance of products by comparing their sales to both the average sales
performance of the product and the previous year's sales */
WITH yearly_product_sales AS (
SELECT
YEAR(f.Order_Date) AS OrderYear,
p.Product_Name,
SUM(f.Sales_Amount) AS TotalSales
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON f.Product_Key = p.Product_Key
WHERE Order_Date IS NOT NULL
GROUP BY YEAR(f.Order_Date), p.Product_Name
)
SELECT
OrderYear,
Product_Name,
TotalSales,
AVG(TotalSales) OVER(PARTITION BY Product_Name) AS AvgSalesByProd,
TotalSales - AVG(TotalSales) OVER(PARTITION BY Product_Name) DiffAvg,
CASE WHEN TotalSales - AVG(TotalSales) OVER(PARTITION BY Product_Name) > 0 THEN 'Above Avg'
	 WHEN TotalSales - AVG(TotalSales) OVER(PARTITION BY Product_Name) < 0 THEN 'Below Avg'
	 ELSE 'Avg'
END AS AvgChange,
-- Year-over-year Analysis
LAG(TotalSales) OVER(PARTITION BY Product_Name ORDER BY OrderYear) AS PrevYearSales,
TotalSales - LAG(TotalSales) OVER(PARTITION BY Product_Name ORDER BY OrderYear) AS DiffPrevYear,
CASE WHEN TotalSales - LAG(TotalSales) OVER(PARTITION BY Product_Name ORDER BY OrderYear) > 0 THEN 'Increase'
	 WHEN TotalSales - LAG(TotalSales) OVER(PARTITION BY Product_Name ORDER BY OrderYear) < 0 THEN 'Decrease'
	 ELSE 'No Change'
END AS PrevYearChange
FROM yearly_product_sales
ORDER BY Product_Name, OrderYear
