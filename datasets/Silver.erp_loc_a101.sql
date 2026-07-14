INSERT INTO Silver.erp_loc_a101 (cid,cntry)

SELECT 
REPLACE(cid,'-','')cid,
CASE WHEN TRIM(cntry)= 'DE' THEN 'Germany'
     WHEN TRIM(cntry) IN ('US','USA') THEN 'United States'
     WHEN Trim(cntry)= '' OR cntry IS NULL THEN 'N/A'
     ELSE TRIM(cntry)
END AS cntry  --Normalize and handle missing or blank country codes
FROM Bronze.erp_loc_a101;



