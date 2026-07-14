--PART-TO-WHOLE PROPORTIONAL ANALYSIS

--Analyze how an individual part is performing compared to the overall,
-- alowwing us to understand which category has the greatest impact on business
--example 
---1.([measure]/Total[Measure])*100 By [Dimension]
---2.(sales/Total Sales) * 100 By Category
--3.(Quantity/Total Quantity) *100 By Country
/*
===============================================================================
Part-to-Whole Analysis
===============================================================================
Purpose:
    - To compare performance or metrics across dimensions or time periods.
    - To evaluate differences between categories.
    - Useful for A/B testing or regional comparisons.

SQL Functions Used:
    - SUM(), AVG(): Aggregates values for comparison.
    - Window Functions: SUM() OVER() for total calculations.
===============================================================================
*/


--Which categories contribute the most to overall sales?

WITH category_sales AS(

SELECT 
category,
SUM(sales_amount) as total_sales                      --here we use window functions
FROM                                                --To display aggregations at multiple levels in the results,use windowfuntions
gold.fact_sales AS  f
LEFT JOIN gold.dim_products AS  p
ON p.product_key= f.product_key
GROUP BY category)

SELECT
category,
total_sales,
SUM(total_sales) OVER() AS overall_sales,
CONCAT(ROUND((CAST(total_sales AS FLOAT)/SUM(total_sales) OVER()*100),2),'%') AS percentage_of_total
FROM category_sales
ORDER BY  total_sales DESC;