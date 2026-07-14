INSERT INTO Silver.crm_prd_info(
        prd_id,
        cat_id,
        prd_key,
        prd_nm,
        prd_cost,
        prd_line,
        prd_start_dt,
        prd_end_dt

 )
select 
      prd_id,
 
      REPLACE(SUBSTRING(prd_key,1,5),'-','_') AS  cat_id,     --SUBSTRING() IT EXTRACTS A SPECIFIC PART OF A STRING
      SUBSTRING(prd_key,7,LEN(prd_key)) AS prd_key,           --LEN() IT RETURNS THE NUMBER OF CHARACTERS IN A STRING
      prd_nm,
      ISNULL(prd_cost,0) AS prd_cost ,                               --ISNULL()REPLACES NULL VALUES WITH A SPECIFIED REPLACEMENT VALUE OR WE CAN USE COALESCE ALSO
    
      CASE WHEN UPPER(TRIM(prd_line))='M' THEN 'Mountain'
           WHEN UPPER(TRIM(prd_line))='R' THEN 'Road'
           WHEN UPPER(TRIM(prd_line))='S'THEN 'Other Sales'
           WHEN UPPER(TRIM(prd_line))='T' THEN 'Touring'
           ELSE 'N/A'
     END AS prd_line,  --Map product line codes to descriptive vlaues
      CAST(prd_start_dt AS DATE) AS prd_start_dt,
      CAST(
      LEAD(prd_start_dt)OVER(PARTITION BY prd_Key ORDER BY prd_start_dt)-1 
      AS DATE
      ) AS  prd_end_dt --LEAD() ACCESS VLAUES FROM THE NEXT ROW WITHIN A WINDOW --CALCUALTE END DATE AS ONE DAY BEFORE THE NEXT START DATE
FROM Bronze.crm_prd_info; 

--SELECT distinct id from Bronze.erp_px_cat_g1v2;


--SELECT
--prd_id,                                               
--prd_key,
--prd_nm,
--prd_start_dt,
--prd_end_dt
--FROM Bronze.crm_prd_info
--WHERE prd_key IN('AC-HE-HL-U509-R', 'AC-HE-U509');

--SELECT * FROM Silver.crm_prd_info;