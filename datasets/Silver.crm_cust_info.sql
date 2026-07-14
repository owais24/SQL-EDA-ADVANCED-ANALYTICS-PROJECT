
SELECT * FROM Silver.crm_cust_info
INSERT INTO Silver.crm_cust_info (
   cst_id,
   cst_key,
   cst_firstname,
   cst_lastname,
   cst_marital_status,
   cst_gndr,
   cst_create_date
)
SELECT 
cst_id,
cst_key,
TRIM(cst_firstname) AS cst_firstname,
TRIM(cst_lastname) AS cst_lastname,
CASE WHEN UPPER(TRIM(cst_material_status))='S' THEN 'Single'           -- HERE WE APPLY UPPER() JUST IN CASE MIXED-CASE VALUES APPEAR LATER IN YOUR COLUMN
     WHEN UPPER(TRIM(cst_material_status))='M' THEN 'Married'          --HERE WE APPLY TRIM()JUST IN CASE SPACES APPEAR LATER IN YOUR COLUMN
     ELSE 'N/A'
 END cst_material_status,
CASE WHEN UPPER(TRIM(cst_gndr))= 'F' THEN 'Female'       --HERE WE APPLY UPPER() JUST IN CASE MIXED-CASE VALUES APPEAR LATER IN YOUR COLUMN
     WHEN UPPER(TRIM(cst_gndr))= 'M' THEN 'Male'         --HERE WE APPLY TRIM()JSUT IN CASE SPACES APPEAR LATER IN YOUR COLUMN
     ELSE 'N/A'
END cst_gndr,
cst_create_date
FROM
(
SELECT * ,
    ROW_NUMBER()OVER (PARTITION BY cst_id ORDER BY cst_create_date DESC) AS flag_last
FROM Bronze.crm_cust_info)T WHERE flag_last =1; 