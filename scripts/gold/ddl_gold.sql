/*
=============================================================================
DDL Script: Create Gold Views
=============================================================================
Script Purpose:
  This script creates views for the Gold layer in the data warehouse.
  The Gold layer represents the final dimension and fact tables (Star Schema)

  Each view performs transformations and combines data from this Silver layer
  to produce a clean, enriched, and business-ready dataset.

Usage:
  - This views can be queried directly for analytics and reporting.
=============================================================================
*/

-- ==========================================================================
-- Create Dimension: gold.dim_customers
-- ==========================================================================
IF OBJECT_ID('gold.dim_customers', 'V') IS NOT NULL
	DROP VIEW gold.dim_customers;
GO

CREATE VIEW gold.dim_customers AS
SELECT
	ROW_NUMBER() OVER(ORDER BY cst_id) AS Customer_Key,
	ci.cst_id AS Customer_ID,
	ci.cst_key AS Customer_Number,
	ci.cst_firstname AS First_Name,
	ci.cst_lastname AS Last_Name,
	la.cntry AS Country,
	ci.cst_marital_status AS Marital_Status,
	CASE WHEN ci.cst_gndr <> 'N/A' THEN ci.cst_gndr
		 ELSE COALESCE(ca.gen, 'N/A')
		 END AS Gender,
	ca.bdate AS Birthdate,
	ci.cst_crate_date AS Create_Date
FROM silver.crm_cust_info AS ci
LEFT JOIN silver.erp_cust_az12 ca
ON ci.cst_key = ca.cid
LEFT JOIN silver.erp_loc_a101 la
ON ci.cst_key = la.cid

-- ==========================================================================
-- Create Dimension: gold.dim_products
-- ==========================================================================
IF OBJECT_ID('gold.dim_products', 'V') IS NOT NULL
	DROP VIEW gold.dim_products;
GO

CREATE VIEW gold.dim_products AS
SELECT
	ROW_NUMBER() OVER(ORDER BY pn.prd_start_dt, pn.prd_key) AS Product_Key,
	pn.prd_id AS Product_ID,
	pn.prd_key AS Product_Number,
	pn.prd_nm AS Product_Name,
	pn.cat_id AS Category_ID,
	pc.cat AS Category,
	pc.subcat AS Sub_Category,
	pc.maintenance AS Maintenance,
	pn.prd_cost AS Cost,
	pn.prd_line AS Product_Line,
	pn.prd_start_dt AS Start_Date
FROM silver.crm_prd_info pn
LEFT JOIN silver.erp_px_cat_g1v2 pc
ON pn.cat_id = pc.id
WHERE prd_end_dt IS NULL -- Filter out all historical data

-- ==========================================================================
-- Create Dimension: gold.fact_sales
-- ==========================================================================
IF OBJECT_ID('gold.fact_sales', 'V') IS NOT NULL
	DROP VIEW gold.fact_sales;
GO

CREATE VIEW gold.fact_sales AS
SELECT
sd.sls_ord_num AS Order_Number,
pr.product_key AS Product_Key,
cu.customer_key AS Customer_Key,
sd.sls_order_dt AS Order_Date,
sd.sls_ship_dt AS Shipping_Date,
sd.sls_due_dt AS Due_Date,
sd.sls_sales AS Sales_Amount,
sd.sls_quantity AS Quantity,
sd.sls_price AS Price
FROM silver.crm_sales_details sd
LEFT JOIN gold.dim_products pr
ON sd.sls_prd_key = pr.product_number
LEFT JOIN gold.dim_customers cu
ON sd.sls_cust_id = cu.customer_id
