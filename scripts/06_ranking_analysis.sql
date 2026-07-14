--RANKING
--ORDER THE VALUES OF DIMENSIONS BY MEASURE.
-- TOP N PERFORMERS | Bottom N performers
-- rank[dimension] by [measure]
--1. rank countries by total sales.
--2. Top 5 Products By quantity.
--3. Bottom 3 Customers by total orders.
-- keys words to use
-- TOP
-- rank()
-- dense_rank()
-- row_number()
-- we can use window funcations for more flexible and complex queries with extra details 
/*
===============================================================================
Ranking Analysis
===============================================================================
Purpose:
    - To rank items (e.g., products, customers) based on performance or other metrics.
    - To identify top performers or laggards.

SQL Functions Used:
    - Window Ranking Functions: RANK(), DENSE_RANK(), ROW_NUMBER(), TOP
    - Clauses: GROUP BY, ORDER BY
===============================================================================
*/



--which 5 products generate the highest reveneue?
SELECT TOP 5
p.product_name,
SUM(f.sales_amount) as total_revenue
FROM gold.fact_sales as f
LEFT JOIN gold.dim_products p
ON p.product_key= f.product_key
GROUP BY p.product_name
ORDER BY total_revenue DESC

-- by using window functions
SELECT * FROM

(SELECT 
p.product_name,
SUM(f.sales_amount) as total_revenue,
ROW_NUMBER()OVER (ORDER BY SUM(f.sales_amount) DESC ) AS rank_products
FROM gold.fact_sales as f
LEFT JOIN gold.dim_products p
ON p.product_key= f.product_key
GROUP BY p.product_name) t
WHERE rank_products <=5


--which 5 SUBCATEGORY generate the highest reveneue?
SELECT TOP 5
p.subcategory,
SUM(f.sales_amount) as total_revenue
FROM gold.fact_sales as f
LEFT JOIN gold.dim_products p
ON p.product_key= f.product_key
GROUP BY p.subcategory
ORDER BY total_revenue DESC

--What are the 5 worst-performing products in terms of sales?
SELECT TOP 5
p.product_name,
SUM(f.sales_amount) as total_revenue
FROM gold.fact_sales as f
LEFT JOIN gold.dim_products p
ON p.product_key= f.product_key
GROUP BY p.product_name
ORDER BY total_revenue ASC

--What are the 5 worst-performing subcategory in terms of sales?
SELECT TOP 5
p.subcategory,
SUM(f.sales_amount) as total_revenue
FROM gold.fact_sales as f
LEFT JOIN gold.dim_products p
ON p.product_key= f.product_key
GROUP BY p.subcategory
ORDER BY total_revenue ASC

--FIND THE TOP 10 CUSTOMERS WHO HAVE GENERATED THE HIGHEST REVENUE 
SELECT TOP 10
c.customer_key,
c.first_name,
c.last_name,
SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_customers AS c
ON c.customer_key= f.customer_key
GROUP BY
c.customer_key,
c.first_name,
c.last_name
ORDER BY total_revenue DESC;


-- THE 3 CUSTOMERS WITH THE FEWEST  ORDERS PLACED 
SELECT TOP 3
c.customer_key,
c.first_name,
c.last_name,
COUNT(DISTINCT order_number) AS total_orders
FROM gold.fact_sales AS f
LEFT JOIN gold.dim_customers AS c
ON c.customer_key= f.customer_key
GROUP BY
c.customer_key,
c.first_name,
c.last_name
ORDER BY total_orders ASC;
