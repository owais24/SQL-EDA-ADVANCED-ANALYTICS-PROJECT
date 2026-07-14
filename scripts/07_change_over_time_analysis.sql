--CHANGE OVER TIME TRENDS
-- ANALYZE HOW A MEASURE EVOLVES OVER TIME.
--HELPS TRACK TENDS AND IDENTIFY SEASSONALITY IN YOUR DATA
--[MEASURE] BY [DATA TIME]
--EXAMPLE
-- TOTAL SALES BY YEAR
-- AVERAGE COST BY MONTH 
/*
===============================================================================
Change Over Time Analysis
===============================================================================
Purpose:
    - To track trends, growth, and changes in key metrics over time.
    - For time-series analysis and identifying seasonality.
    - To measure growth or decline over specific periods.

SQL Functions Used:
    - Date Functions: DATEPART(), DATETRUNC(), FORMAT()
    - Aggregate Functions: SUM(), COUNT(), AVG()
===============================================================================
*/

-- Analyse sales performance over time
-- Quick Date Functions



-- changes over years, A high-level overview insights that helps with strategic decision-making.
--Analyze Sales Peformance Over Time by year.
SELECT
YEAR(order_date) as order_year,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM Gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date)
ORDER BY   YEAR(order_date)


--Changes over months Detailed insight to discover seasonality in your data
--Analyze Sales Peformance Over Time by MONTHS.
SELECT
YEAR(order_date) as order_year,
MONTH(order_date) as order_month,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM Gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date),MONTH(order_date)
ORDER BY YEAR(order_date),MONTH(order_date)

--another way to wrtie above query instead of using year nad month
--DATETRUNC()
--Rounds a date or timestamp to specified date part
SELECT
DATETRUNC(month,order_date) as order_date,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM Gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(month,order_date) 
ORDER BY   DATETRUNC(month,order_date) 

--other way of sorting like datetrunc where year and month in one column 
SELECT
DATETRUNC(year,order_date) as order_date,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM Gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY DATETRUNC(year,order_date) 
ORDER BY   DATETRUNC(year,order_date) 

--othr way of formating like year-month eg 2010-dec 
SELECT
FORMAT ( order_date, 'yyyy-MMM') as order_date,
SUM(sales_amount) as total_sales,
COUNT(DISTINCT customer_key) as total_customers,
SUM(quantity) as total_quantity
FROM Gold.fact_sales
WHERE order_date IS NOT NULL
GROUP BY FORMAT ( order_date, 'yyyy-MMM')
ORDER BY   FORMAT ( order_date, 'yyyy-MMM')