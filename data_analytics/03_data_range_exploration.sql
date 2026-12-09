-- Find the date of the first and last order
-- How many years of sales are available

SELECT
MIN(Order_Date),
MAX(Order_Date),
DATEDIFF(YEAR, MIN(Order_Date), MAX(Order_Date)) 
FROM gold.fact_sales

-- Find the youngest and the oldest customer
SELECT
MIN(Birthdate),
DATEDIFF(YEAR, MIN(Birthdate), GETDATE()) AS Oldest,
MAX(Birthdate),
DATEDIFF(YEAR, MAX(Birthdate), GETDATE()) AS Youngest
FROM gold.dim_customers
