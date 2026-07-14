INSERT INTO Silver.crm_sales_details(
       sls_ord_num,
       sls_prd_key,
       sls_cust_id,
       sls_order_dt,
       sls_ship_dt,
       sls_due_dt,
       sls_sales,
       sls_quantity,
       sls_price
)
SELECT
sls_ord_num,
sls_prd_key ,
sls_cust_id,
 CASE WHEN sls_order_dt=0 OR LEN(sls_order_dt)!=8 THEN NULL
      ELSE CAST(CAST(sls_order_dt AS VARCHAR) AS DATE)
      END AS sls_order_dt,

CASE WHEN sls_ship_dt=0 OR LEN(sls_ship_dt)!=8 THEN NULL
      ELSE CAST(CAST(sls_ship_dt AS VARCHAR) AS DATE)
      END AS sls_ship_dt,

CASE WHEN sls_due_dt=0 OR LEN(sls_due_dt)!=8 THEN NULL
      ELSE CAST(CAST(sls_due_dt AS VARCHAR) AS DATE)
      END AS sls_due_dt,


CASE WHEN sls_sales IS NULL or sls_sales<=0 or sls_sales != sls_quantity * ABS(sls_price)  --abs()returns absolute value of numbmer measn negative to posit ive
     THEN sls_quantity * ABS(sls_price)
     ELSE sls_sales
END AS sls_sales,  --RECALCULATE SALES IF ORIGINAL VALUE IS MISSING OR INCORRECT
sls_quantity,

CASE WHEN sls_price IS NULL OR sls_price<=0
     THEN sls_sales/ NULLIF(sls_quantity,0)
     ELSE sls_price  --DERIVE PRICE IF ORIGINAL VALUE IS INVALID
END AS sls_price
FROM Bronze.crm_sales_details 