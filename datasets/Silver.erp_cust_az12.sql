INSERT INTO Silver.erp_cust_az12(cid,bdate,gen)
SELECT 

CASE WHEN cid LIKE 'NAS%' THEN SUBSTRING(cid,4,LEN(cid))   --'Remove 'NAS' prefix if present
     ELSE cid
END AS cid,

CASE WHEN bdate > GETDATE() then NULL  
     ELSE bdate
END AS bdate, --Set future birthdates to NULL

CASE WHEN UPPER(TRIM(gen)) IN ('F', 'FEMALE') THEN 'Female'
     WHEN UPPER(TRIM(gen)) IN ('M','MALE') THEN 'Male'
     ELSE 'N/A'
END AS gen  -- Normalize gender values and handle unknown cases 
FROM
Bronze.erp_cust_az12
