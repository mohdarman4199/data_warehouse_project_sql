-- Which 5 products generate the highest revenue?
SELECT TOP 5
p.Product_Name,
SUM(f.Sales_Amount) AS TotalRevenue
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON f.Product_Key = p.Product_Key
GROUP BY Product_Name
ORDER BY TotalRevenue DESC

-- Using Window Function
SELECT *
FROM (
	SELECT
	p.Product_Name,
	SUM(f.Sales_Amount) AS TotalRevenue,
	ROW_NUMBER() OVER(ORDER BY SUM(f.Sales_Amount) DESC) AS RankProduct
	FROM gold.fact_sales f
	LEFT JOIN gold.dim_products p
	ON f.Product_Key = p.Product_Key
	GROUP BY Product_Name)t
WHERE RankProduct <= 5

-- What are the 5 worst-performing products in terms of sales?
SELECT TOP 5
p.Product_Name,
SUM(f.Sales_Amount) AS TotalRevenue
FROM gold.fact_sales f
LEFT JOIN gold.dim_products p
ON f.Product_Key = p.Product_Key
GROUP BY Product_Name
ORDER BY TotalRevenue

-- Find the top 10 customers who have generated the highest revenue
SELECT TOP 10
c.Customer_Key,
c.First_Name,
c.Last_Name,
SUM(f.Sales_Amount) AS TotalRevenue
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON f.Customer_Key = c.Customer_Key
GROUP BY c.Customer_Key, c.First_Name, c.Last_Name
ORDER BY TotalRevenue DESC

-- The 3 customers with the fewest orders placed
SELECT TOP 3
c.Customer_Key,
c.First_Name,
c.Last_Name,
COUNT(DISTINCT Order_Number) AS TotalOrders
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON f.Customer_Key = c.Customer_Key
GROUP BY c.Customer_Key, c.First_Name, c.Last_Name
ORDER BY TotalOrders
