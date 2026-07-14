

select 
cst_ID,
count(*)
from
bronze.crm_cust_info
GROUP BY cst_id
HAVING count(*) >1 or cst_id is null