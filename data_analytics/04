-- Generate a report that shows all key metrics of the business
SELECT
'Total Sales' AS Measure_Name,
SUM(Sales_Amount) AS Measure_Value
FROM gold.fact_sales
UNION
SELECT
'Total Quantity',
SUM(Quantity)
FROM gold.fact_sales
UNION
SELECT
'AverageSP',
AVG(Price)
FROM gold.fact_sales
UNION
SELECT
'No. of Orders',
COUNT(DISTINCT Order_Number)
FROM gold.fact_sales
UNION
SELECT
'No. of Products',
COUNT(Product_Number)
FROM gold.dim_products
UNION
SELECT
'No. of Customers',
COUNT (Customer_ID)
FROM gold.dim_customers

-- Find the total number of customers that has placed an order
SELECT
COUNT (DISTINCT Customer_Key) AS TotalCustomers
FROM gold.fact_sales
