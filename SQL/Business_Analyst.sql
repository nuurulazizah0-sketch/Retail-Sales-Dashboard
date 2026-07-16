USE RetailSalesDW;

/*==============================================================================
Business Question 1
How is the business performing overall?

Purpose:
Calculate the key business KPIs used in the Sales Overview dashboard.
==============================================================================*/

SELECT
    SUM(total_amount) AS Total_Sales,
    COUNT(sales_id) AS Total_Orders,
    COUNT(DISTINCT customer_sk) AS Total_Customers,
    ROUND(SUM(total_amount) * 1.0 / COUNT(sales_id),2) AS Average_Order_Value
FROM fact_sales_normalized;



/*==============================================================================
Business Question 2
Is revenue growing consistently over time?

Purpose:
Analyze monthly sales performance to identify growth trends and revenue changes
throughout the year.
==============================================================================*/

SELECT

    YEAR(sales_date) AS Sales_Year,
    MONTH(sales_date) AS Sales_Month,

    SUM(total_amount) AS Monthly_Sales

FROM fact_sales_normalized

GROUP BY

    YEAR(sales_date),
    MONTH(sales_date)

ORDER BY

    Sales_Year,
    Sales_Month;



/*==============================================================================
Business Question 3
Which product categories generate the highest revenue?

Purpose:
Compare revenue contribution across all product categories.
==============================================================================*/

SELECT

    p.category,

    SUM(f.total_amount) AS Total_Sales

FROM fact_sales_normalized f

INNER JOIN dim_products p

ON f.product_sk = p.product_sk

GROUP BY

    p.category

ORDER BY

    Total_Sales DESC;



/*==============================================================================
Business Question 4
Which stores generate the highest revenue?

Purpose:
Identify the Top 10 stores contributing the highest sales revenue.
==============================================================================*/

SELECT TOP (10)

    s.store_name,

    SUM(f.total_amount) AS Total_Sales

FROM fact_sales_normalized f

INNER JOIN dim_stores s

ON f.store_sk = s.store_sk

GROUP BY

    s.store_name

ORDER BY

    Total_Sales DESC;



/*==============================================================================
Business Question 5
How is revenue distributed across store types?

Purpose:
Evaluate sales contribution from each retail channel.
==============================================================================*/

SELECT

    s.store_type,

    SUM(f.total_amount) AS Total_Sales

FROM fact_sales_normalized f

INNER JOIN dim_stores s

ON f.store_sk = s.store_sk

GROUP BY

    s.store_type

ORDER BY

    Total_Sales DESC;



/*==============================================================================
Business Question 6
Which products generate the highest revenue?

Purpose:
Identify the Top 10 highest-selling products.
==============================================================================*/

SELECT TOP (10)

    p.product_name,

    SUM(f.total_amount) AS Total_Sales

FROM fact_sales_normalized f

INNER JOIN dim_products p

ON f.product_sk = p.product_sk

GROUP BY

    p.product_name

ORDER BY

    Total_Sales DESC;



/*==============================================================================
Business Question 7
Which brands generate the highest revenue?

Purpose:
Compare brand performance based on total sales revenue.
==============================================================================*/

SELECT TOP (10)

    p.brand,

    SUM(f.total_amount) AS Total_Sales

FROM fact_sales_normalized f

INNER JOIN dim_products p

ON f.product_sk = p.product_sk

GROUP BY

    p.brand

ORDER BY

    Total_Sales DESC;



/*==============================================================================
Business Question 8
Which salespersons generate the highest revenue?

Purpose:
Evaluate salesperson performance based on generated sales.
==============================================================================*/

SELECT TOP (10)

    sp.salesperson_name,

    SUM(f.total_amount) AS Total_Sales

FROM fact_sales_normalized f

INNER JOIN dim_salespersons sp

ON f.salesperson_sk = sp.salesperson_sk

GROUP BY

    sp.salesperson_name

ORDER BY

    Total_Sales DESC;



/*==============================================================================
Business Question 9
Which customers generate the highest revenue?

Purpose:
Identify the highest-value customers based on total revenue.
==============================================================================*/

SELECT TOP (10)

    CONCAT(c.first_name,' ',c.last_name) AS Customer_Name,

    SUM(f.total_amount) AS Total_Sales

FROM fact_sales_normalized f

INNER JOIN dim_customers c

ON f.customer_sk = c.customer_sk

GROUP BY

    CONCAT(c.first_name,' ',c.last_name)

ORDER BY

    Total_Sales DESC;



/*==============================================================================
Business Question 10
Which customer segments contribute the highest revenue?

Purpose:
Compare revenue generated by each customer segment.
==============================================================================*/

SELECT

    c.customer_segment,

    SUM(f.total_amount) AS Total_Sales

FROM fact_sales_normalized f

INNER JOIN dim_customers c

ON f.customer_sk = c.customer_sk

GROUP BY

    c.customer_segment

ORDER BY

    Total_Sales DESC;



/*==============================================================================
Business Question 11
Which cities generate the highest sales?

Purpose:
Analyze customer geographical distribution based on sales revenue.
==============================================================================*/

SELECT TOP (10)

    c.residential_location,

    SUM(f.total_amount) AS Total_Sales

FROM fact_sales_normalized f

INNER JOIN dim_customers c

ON f.customer_sk = c.customer_sk

GROUP BY

    c.residential_location

ORDER BY

    Total_Sales DESC;



/*==============================================================================
Business Question 12
What is the average revenue generated per customer?

Purpose:
Measure average customer value across the business.
==============================================================================*/

SELECT

    ROUND(SUM(total_amount) * 1.0 /
    COUNT(DISTINCT customer_sk),2) AS Average_Revenue_Per_Customer

FROM fact_sales_normalized;
