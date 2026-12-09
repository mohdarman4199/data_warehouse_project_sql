/*
======================================================================
Customer Report
======================================================================
Purpose:
  - This report consolidates key customer metrics and behaviours

Highlights:
  1. Gathers essential fields such as names, ages, and transaction details.
  2. Segments customer into catrgories (VIP, Regular, New) and age groups.
  3. Aggregates customer-level metrics:
	- total orders
	- total sales
	- total quantity purchased
	- total products
	- lifespan (in months)
  4. Calculates valuable KPIs:
	- recency (months since last order)
	- average order value
	- average monthly spend
======================================================================
*/
CREATE VIEW gold.report_customers AS
WITH BaseQuery AS (
/*--------------------------------------------------------------------
1) Base Query: Retrieves core columns from tables
--------------------------------------------------------------------*/
SELECT
f.Order_Number,
f.Product_Key,
f.Order_Date,
f.Sales_Amount,
f.Quantity,
c.Customer_Key,
c.Customer_Number,
CONCAT(c.First_Name, ' ', c.Last_Name) AS CustomerName,
DATEDIFF(YEAR, c.Birthdate, GETDATE()) AS Age
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON c.Customer_Key = f.Customer_Key
WHERE Order_Date IS NOT NULL)

, CustomerAggregation AS (
/*--------------------------------------------------------------------
2) Customer Aggregations: Summaries key metrics at the customer level
--------------------------------------------------------------------*/
SELECT
Customer_Key,
Customer_Number,
CustomerName,
Age,
COUNT(DISTINCT Order_Number) as TotalOrders,
SUM(Sales_Amount) AS TotalSales,
SUM(Quantity) AS TotalQty,
COUNT(DISTINCT Product_Key) AS TotalProducts,
MAX(Order_Date) AS LastOrderDate,
DATEDIFF(MONTH, MIN(Order_Date), MAX(Order_Date)) AS Lifespan
FROM BaseQuery
GROUP BY 
	Customer_Key,
	Customer_Number,
	CustomerName,
	Age
)
SELECT
Customer_Key,
Customer_Number,
CustomerName,
Age,
CASE WHEN Age < 20 THEN 'Under 20'
	 WHEN Age BETWEEN 20 AND 29 THEN '20-29'
	 WHEN Age BETWEEN 30 AND 39 THEN '30-39'
	 WHEN Age BETWEEN 40 AND 49 THEN '40-39'
	 ELSE '50 and above'
END AS AgeGorup,
CASE 
	 WHEN TotalSales > 5000 AND Lifespan >= 12 THEN 'VIP'
	 WHEN TotalSales <= 5000 AND Lifespan >= 12 THEN 'Regular'
	 ELSE 'New'
END AS CustomerLabel,
LastOrderDate,
DATEDIFF(MONTH, LastOrderDate, GETDATE()) AS Recency,
TotalOrders,
TotalSales,
TotalQty,
TotalProducts,
Lifespan,
-- Compute average order value (AOV)
CASE WHEN TotalOrders = 0 THEN 0
	 ELSE TotalSales / TotalOrders
END AS AvgOrderValue,

-- Compute average monthly spend
CASE WHEN Lifespan = 0 THEN TotalSales
	 ELSE TotalSales / Lifespan
END AS AvgMonthlySpend
FROM CustomerAggregation
