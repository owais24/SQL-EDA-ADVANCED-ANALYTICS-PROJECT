
/*
===============================================================================
Date Range Exploration 
===============================================================================
Purpose:
    - To determine the temporal boundaries of key data points.
    - To understand the range of historical data.

SQL Functions Used:
    - MIN(), MAX(), DATEDIFF()
===============================================================================
*/

--Find the date of the first and last order

SELECT
MIN(order_date) AS first_order_date,
MAX(order_date) AS last_order_date
FROM gold.fact_sales;

--how many years,months sales are available
SELECT
DATEDIFF(year,MIN(order_date),MAX(order_date)) AS order_range_years,
DATEDIFF(MONTH,MIN(order_date),MAX(order_date)) AS order_range_months
FROM gold.fact_sales;

--find the youngest and oldest customer
SELECT 
MIN(birthdate) AS youngest_customer,
MAX(birthdate) AS oldest_custoemr,
DATEDIFF(YEAR,MIN(birthdate),GETDATE()) AS oldest_age,
DATEDIFF(YEAR,MAX(birthdate),GETdate()) AS youngest_age
FROM gold.dim_customers;