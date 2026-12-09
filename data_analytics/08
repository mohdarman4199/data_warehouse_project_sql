-- Calculate the total sales per month
-- and the running total of sales over time
SELECT
OrderDate,
TotalSales,
SUM(TotalSales) OVER(PARTITION BY YEAR(OrderDate) ORDER BY OrderDate) RunningTotal,
AvgPrice,
AVG(AvgPrice) OVER(PARTITION BY YEAR(OrderDate) ORDER BY OrderDate) MovingAvg
FROM (
	SELECT
	DATETRUNC(MONTH, Order_Date) AS OrderDate,
	SUM(Sales_Amount) AS TotalSales,
	AVG(Price) AS AvgPrice
	FROM gold.fact_sales
	WHERE Order_Date IS NOT NULL
	GROUP BY DATETRUNC(MONTH, Order_Date)
