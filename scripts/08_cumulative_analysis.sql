--CUMULATIVE ANALYSIS

--Aggreagate the data progressivley over time.
--Helps to understand whether our business is growing or declining.
--[Cumulative Measure] By[ Date Dimension]

--EXAMPLE 
--1. Running total sales By year
--2.Moving Average of Sales By Month
/*
===============================================================================
Cumulative Analysis
===============================================================================
Purpose:
    - To calculate running totals or moving averages for key metrics.
    - To track performance over time cumulatively.
    - Useful for growth analysis or identifying long-term trends.

SQL Functions Used:
    - Window Functions: SUM() OVER(), AVG() OVER()
===============================================================================
*/


--1.Calculate the total sales per month
-- and the running total of sales over time 
SELECT 
order_Date,
total_sales,
--window function
--addingg each row's value to the sum of all the previous row's values
--default window frame
-- Betweeen unbounded preceding and current row
SUM(total_sales) OVER(PARTITION BY order_date ORDER BY order_date) as running_total_sales
FROM
(SELECT 
DATETRUNC(month,order_Date) AS order_date,
SUM(sales_amount) AS total_sales
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(month,order_date)
)t

--2.Calculate the total sales per YEAR
SELECT 
order_Date,
total_sales,
--window function
--addingg each row's value to the sum of all the previous row's values
--default window frame
-- Betweeen unbounded preceding and current row
SUM(total_sales) OVER(PARTITION BY order_date ORDER BY order_date) as running_total_sales
FROM
(SELECT 
DATETRUNC(YEAR,order_Date) AS order_date,
SUM(sales_amount) AS total_sales
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(YEAR,order_date)
)t


--3.and the running total of sales over time 
SELECT 
order_Date,
total_sales,
--window function
--addingg each row's value to the sum of all the previous row's values
--default window frame
-- Betweeen unbounded preceding and current row
SUM(total_sales) OVER(PARTITION BY order_date ORDER BY order_date) as running_total_sales,
AVG(avg_price) OVER(PARTITION BY order_date ORDER BY order_date) as   moving_avg_price
FROM
(SELECT 
DATETRUNC(month,order_Date) AS order_date,
SUM(sales_amount) AS total_sales,
AVG(sls_price) AS avg_price
FROM gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(month,order_date)
)t

