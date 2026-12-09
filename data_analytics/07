-- Analyze Sales Performance Over Time
SELECT
YEAR(Order_Date) OrderYear,
MONTH(Order_Date) OrderMonth,
SUM(Sales_Amount) AS TotalSales,
COUNT(DISTINCT Customer_Key) AS TotalCustomers,
SUM(Quantity) AS TotalQty
FROM gold.fact_sales
WHERE Order_Date IS NOT NULL
GROUP BY YEAR(Order_Date), MONTH(Order_Date)
ORDER BY YEAR(Order_Date), MONTH(Order_Date)

SELECT
DATETRUNC(MONTH, Order_Date) OrderDate,
SUM(Sales_Amount) AS TotalSales,
COUNT(DISTINCT Customer_Key) AS TotalCustomers,
SUM(Quantity) AS TotalQty
FROM gold.fact_sales
WHERE Order_Date IS NOT NULL
GROUP BY DATETRUNC(MONTH, Order_Date)
ORDER BY DATETRUNC(MONTH, Order_Date)

SELECT
FORMAT(Order_Date, 'MMM-yyyy') OrderDate,
SUM(Sales_Amount) AS TotalSales,
COUNT(DISTINCT Customer_Key) AS TotalCustomers,
SUM(Quantity) AS TotalQty
FROM gold.fact_sales
WHERE Order_Date IS NOT NULL
GROUP BY FORMAT(Order_Date, 'MMM-yyyy')
ORDER BY FORMAT(Order_Date, 'MMM-yyyy')

-- How many new customers were added each year
SELECT
DATETRUNC(YEAR, Create_Date) AS CreateYear,
COUNT(Customer_Key) AS TotalCustomer
FROM gold.dim_customers
GROUP BY DATETRUNC(YEAR, Create_Date)
ORDER BY DATETRUNC(YEAR, Create_Date)
