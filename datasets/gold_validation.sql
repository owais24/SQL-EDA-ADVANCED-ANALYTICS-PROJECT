--foreign key integrity (dimensions)
-- fact check check if all dimension tables can successfully join to the fact table 
SELECT * FROM Gold.fact_sales f
LEFT JOIN  Gold.dim_customers c
ON c.customer_key= f.customer_key
WHERE c.customer_key IS  NULL;

--check for not matching rows which shows flaws in data 
SELECT * FROM Gold.fact_sales f
LEFT JOIN  Gold.dim_products p
ON p.product_key= f.product_key
WHERE p.product_key IS  NULL;