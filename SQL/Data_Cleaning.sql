USE RetailSalesDW;

/* Check Total Records */

SELECT COUNT(*) AS total_customers
FROM dim_customers;

SELECT COUNT(*) AS total_products
FROM dim_products;

SELECT COUNT(*) AS total_stores
FROM dim_stores;

SELECT COUNT(*) AS total_salespersons
FROM dim_salespersons;

SELECT COUNT(*) AS total_campaigns
FROM dim_campaigns;

SELECT COUNT(*) AS total_dates
FROM dim_dates;

SELECT COUNT(*) AS total_transactions
FROM fact_sales_normalized;


/* Check Missing Values */

-- Customers

SELECT *
FROM dim_customers
WHERE customer_id IS NULL
   OR first_name IS NULL
   OR last_name IS NULL
   OR email IS NULL
   OR residential_location IS NULL
   OR customer_segment IS NULL;

-- Products

SELECT *
FROM dim_products
WHERE product_id IS NULL
   OR product_name IS NULL
   OR category IS NULL
   OR brand IS NULL
   OR origin_location IS NULL;

-- Stores

SELECT *
FROM dim_stores
WHERE store_id IS NULL
   OR store_name IS NULL
   OR store_type IS NULL
   OR store_location IS NULL;

-- Salespersons

SELECT *
FROM dim_salespersons
WHERE salesperson_id IS NULL
   OR salesperson_name IS NULL
   OR salesperson_role IS NULL;

-- Campaigns

SELECT *
FROM dim_campaigns
WHERE campaign_id IS NULL
   OR campaign_name IS NULL
   OR campaign_budget IS NULL;

-- Dates

SELECT *
FROM dim_dates
WHERE full_date IS NULL;

-- Fact Sales

SELECT *
FROM fact_sales_normalized
WHERE sales_id IS NULL
   OR customer_sk IS NULL
   OR product_sk IS NULL
   OR store_sk IS NULL
   OR salesperson_sk IS NULL
   OR campaign_sk IS NULL
   OR sales_date IS NULL
   OR total_amount IS NULL;


/* Check Duplicate Records */

SELECT customer_id,
       COUNT(*) AS duplicate_count
FROM dim_customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT product_id,
       COUNT(*) AS duplicate_count
FROM dim_products
GROUP BY product_id
HAVING COUNT(*) > 1;

SELECT store_id,
       COUNT(*) AS duplicate_count
FROM dim_stores
GROUP BY store_id
HAVING COUNT(*) > 1;

SELECT salesperson_id,
       COUNT(*) AS duplicate_count
FROM dim_salespersons
GROUP BY salesperson_id
HAVING COUNT(*) > 1;

SELECT campaign_id,
       COUNT(*) AS duplicate_count
FROM dim_campaigns
GROUP BY campaign_id
HAVING COUNT(*) > 1;

SELECT sales_id,
       COUNT(*) AS duplicate_count
FROM fact_sales_normalized
GROUP BY sales_id
HAVING COUNT(*) > 1;


/* Check Blank Values */

SELECT *
FROM dim_customers
WHERE LTRIM(RTRIM(first_name)) = ''
   OR LTRIM(RTRIM(last_name)) = '';

SELECT *
FROM dim_products
WHERE LTRIM(RTRIM(product_name)) = '';

SELECT *
FROM dim_products
WHERE LTRIM(RTRIM(category)) = '';

SELECT *
FROM dim_products
WHERE LTRIM(RTRIM(brand)) = '';

SELECT *
FROM dim_stores
WHERE LTRIM(RTRIM(store_name)) = '';

SELECT *
FROM dim_salespersons
WHERE LTRIM(RTRIM(salesperson_name)) = '';

SELECT *
FROM dim_campaigns
WHERE LTRIM(RTRIM(campaign_name)) = '';


/* Check Sales Amount */

SELECT *
FROM fact_sales_normalized
WHERE total_amount <= 0;


/* Check Sales Date Range */

SELECT
    MIN(sales_date) AS first_transaction,
    MAX(sales_date) AS last_transaction
FROM fact_sales_normalized;


/* Check Transaction Year */

SELECT DISTINCT
    YEAR(sales_date) AS transaction_year
FROM fact_sales_normalized
ORDER BY transaction_year;


/*Check Customer Segments */

SELECT DISTINCT customer_segment
FROM dim_customers
ORDER BY customer_segment;


/* Check Product Categories */

SELECT DISTINCT category
FROM dim_products
ORDER BY category;


/* Check Brands */

SELECT DISTINCT brand
FROM dim_products
ORDER BY brand;


/* Check Store Types */

SELECT DISTINCT store_type
FROM dim_stores
ORDER BY store_type;


/* Check Referential Integrity */

-- Customer

SELECT f.sales_id
FROM fact_sales_normalized f
LEFT JOIN dim_customers c
ON f.customer_sk = c.customer_sk
WHERE c.customer_sk IS NULL;

-- Product

SELECT f.sales_id
FROM fact_sales_normalized f
LEFT JOIN dim_products p
ON f.product_sk = p.product_sk
WHERE p.product_sk IS NULL;

-- Store

SELECT f.sales_id
FROM fact_sales_normalized f
LEFT JOIN dim_stores s
ON f.store_sk = s.store_sk
WHERE s.store_sk IS NULL;

-- Salesperson

SELECT f.sales_id
FROM fact_sales_normalized f
LEFT JOIN dim_salespersons sp
ON f.salesperson_sk = sp.salesperson_sk
WHERE sp.salesperson_sk IS NULL;

-- Campaign

SELECT f.sales_id
FROM fact_sales_normalized f
LEFT JOIN dim_campaigns c
ON f.campaign_sk = c.campaign_sk
WHERE c.campaign_sk IS NULL;
