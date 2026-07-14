IF OBJECT_ID('gold.dim_products', 'V') IS NOT NULL
    DROP VIEW gold.dim_products;
GO

CREATE VIEW gold.dim_products AS
SELECT
ROW_NUMBER() OVER(ORDER BY pn.prd_start_dt,pn.prd_key) AS product_key, --Creating a surrogate key
pn.prd_id AS product_id,
pn.prd_key AS product_number,
pn.prd_nm AS product_name,
pn.cat_id AS category_id,
pc.cat AS category,
pc.subcat AS subcategory,
pc.maintenance,
pn.prd_cost AS cost,
pn.prd_line AS product_line,
pn.prd_start_dt AS start_date
FROM Silver.crm_prd_info pn
LEFT JOIN Silver.erp_px_cat_g1v2 pc
ON pn.cat_id= pc.id
WHERE prd_end_dt IS NULL  -- Filter out all historical data
GO
--CHECKING QULAITY OF GOLLD CHIECKING UNIQUENESS
--SELECT prd_key,COUNT(*)
--FROM (
--SELECT
--pn.prd_id,
--pn.cat_id,
--pn.prd_key,
--pn.prd_cost,
--pn.prd_line,
--pn.prd_start_dt,
--pc.cat,
--pc.maintenance
--FROM Silver.crm_prd_info pn
--LEFT JOIN Silver.erp_px_cat_g1v2 pc
--ON pn.cat_id= pc.id
--WHERE prd_end_dt IS NULL  -- Filter out all historical data
--)t GROUP BY prd_key 
--HAVING COUNT(*)>1;