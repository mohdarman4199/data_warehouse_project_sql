/* Segment products into cost ranges and count how many products fall into each segment*/

WITH ProductSegment AS
(SELECT
Product_Key,
Product_Name,
Cost,
CASE WHEN Cost <100 THEN 'Below 100'
	 WHEN Cost BETWEEN 100 AND 500 THEN '100-500'
	 WHEN Cost BETWEEN 500 AND 1000 THEN '500-1000'
	 ELSE 'Above 1000'
END AS CostRange
FROM gold.dim_products)
SELECT
CostRange,
COUNT(Product_Name) AS TotalProducts
FROM ProductSegment
GROUP BY CostRange
ORDER BY TotalProducts DESC

/* Group customers into three segments based on their spending behaviour:
- VIP: Customers with at least 12 months of history and spending more than 5000.
- Regular: Customers with at least 12 months of history but spending 5000 or less.
- New: Customers with a lifespan less than 12 months.
And find the total number of customers by each group
*/
WITH CustomerSegment AS
(SELECT
c.Customer_Key,
SUM(f.Sales_Amount) AS TotalSpent,
MIN(Order_Date) AS FirstOrder,
MAX(Order_Date) AS LastOrder,
DATEDIFF(MONTH, MIN(Order_Date), MAX(Order_Date)) AS Lifespan
FROM gold.fact_sales f
LEFT JOIN gold.dim_customers c
ON f.Customer_Key = c.Customer_Key
GROUP BY c.Customer_Key)

SELECT
CustomerLabel,
COUNT(Customer_Key) as TotalCustomers
FROM (
	SELECT
	Customer_Key,
	TotalSpent,
	Lifespan,
	CASE WHEN TotalSpent > 5000 AND Lifespan >= 12 THEN 'VIP'
		 WHEN TotalSpent <= 5000 AND Lifespan >= 12 THEN 'Regular'
		 ELSE 'New'
	END AS CustomerLabel
	FROM CustomerSegment
)t
GROUP BY CustomerLabel
ORDER BY TotalCustomers DESC
