USE RetailSalesDW;

-- KPI - Total Sales
SELECT
    SUM(total_amount) AS total_sales
FROM fact_sales_normalized;

-- KPI - Total Orders
SELECT
    COUNT(sales_id) AS total_orders
FROM fact_sales_normalized;

-- KPI - Average Order Value
SELECT
    SUM(total_amount) * 1.0 / COUNT(sales_id) AS average_order_value
FROM fact_sales_normalized;

-- KPI - Total Customer
SELECT
    COUNT(DISTINCT customer_sk) AS total_customer
FROM fact_sales_normalized;

-- KPI - Average Revenue per Customer
SELECT
    SUM(total_amount) * 1.0 /
    COUNT(DISTINCT customer_sk) AS average_revenue_per_customer
FROM fact_sales_normalized;

-- KPI - Top Brand
SELECT TOP 1
    p.brand,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_products p
    ON f.product_sk = p.product_sk
GROUP BY
    p.brand
ORDER BY
    total_sales DESC;

-- KPI - Top Selling Product
SELECT TOP 1
    p.product_name,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_products p
    ON f.product_sk = p.product_sk
GROUP BY
    p.product_name
ORDER BY
    total_sales DESC;

-- KPI - Top Customer
SELECT TOP 1
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_customers c
    ON f.customer_sk = c.customer_sk
GROUP BY
    CONCAT(c.first_name, ' ', c.last_name)
ORDER BY
    total_sales DESC;

-- KPI - Top Customer Segment
SELECT TOP 1
    c.customer_segment,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_customers c
    ON f.customer_sk = c.customer_sk
GROUP BY
    c.customer_segment
ORDER BY
    total_sales DESC;


-- Monthly Sales Trend
SELECT
    YEAR(sales_date) AS sales_year,
    MONTH(sales_date) AS sales_month,
    SUM(total_amount) AS total_sales
FROM fact_sales_normalized
GROUP BY
    YEAR(sales_date),
    MONTH(sales_date)
ORDER BY
    sales_year,
    sales_month;

-- Sales by Product Category
SELECT
    p.category,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_products p
    ON f.product_sk = p.product_sk
GROUP BY
    p.category
ORDER BY
    total_sales DESC;

-- Sales by Store Type
SELECT
    s.store_type,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_stores s
    ON f.store_sk = s.store_sk
GROUP BY
    s.store_type
ORDER BY
    total_sales DESC;

-- Sales by Customer City
SELECT
    c.residential_location,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_customers c
    ON f.customer_sk = c.customer_sk
GROUP BY
    c.residential_location
ORDER BY
    total_sales DESC;


-- Top 10 Products
SELECT TOP 10
    p.product_name,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_products p
    ON f.product_sk = p.product_sk
GROUP BY
    p.product_name
ORDER BY
    total_sales DESC;

-- Top 10 Brands
SELECT TOP 10
    p.brand,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_products p
    ON f.product_sk = p.product_sk
GROUP BY
    p.brand
ORDER BY
    total_sales DESC;


-- Top 10 Stores
SELECT TOP 10
    s.store_name,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_stores s
    ON f.store_sk = s.store_sk
GROUP BY
    s.store_name
ORDER BY
    total_sales DESC;


-- Top 10 Salesperson by Revenue
SELECT TOP 10
    sp.salesperson_name,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_salespersons sp
    ON f.salesperson_sk = sp.salesperson_sk
GROUP BY
    sp.salesperson_name
ORDER BY
    total_sales DESC;


-- Customer Distribution
SELECT
    customer_segment,
    COUNT(*) AS total_customer
FROM dim_customers
GROUP BY
    customer_segment
ORDER BY
    total_customer DESC;

-- Top 10 Customers
SELECT TOP 10
    CONCAT(c.first_name, ' ', c.last_name) AS customer_name,
    SUM(f.total_amount) AS total_sales
FROM fact_sales_normalized f
INNER JOIN dim_customers c
    ON f.customer_sk = c.customer_sk
GROUP BY
    CONCAT(c.first_name, ' ', c.last_name)
ORDER BY
    total_sales DESC;