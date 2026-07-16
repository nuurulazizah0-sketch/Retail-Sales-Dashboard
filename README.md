# 📊 Retail Sales Dashboard

An end-to-end Data Analytics project built using **SQL Server** and **Power BI** to analyze retail sales performance and support data-driven business decision-making.

---

# Dashboard Preview

### Sales Overview

![Sales Overview](Images/sales_overview.png)

### Product Detail

![Product Detail](Images/product_detail.png)

### Customer Detail

![Customer Detail](Images/customer_detail.png)

---

# Project Overview

As retail businesses continue to generate large volumes of transactional data, management requires timely and accurate insights to monitor business performance.

This project transforms raw sales data into an interactive Power BI dashboard that provides visibility into revenue, products, brands, stores, salespersons, and customer performance.

The project follows a complete data analytics workflow, including SQL data preparation, data cleaning, validation, business analysis, dashboard development, and business recommendations.

---

# Business Request

The project was initiated following a request from the Sales Manager to consolidate sales reporting into a single interactive dashboard.

The dashboard should help management answer questions such as:

- How is the business performing overall?
- Is revenue growing consistently?
- Which products and brands generate the highest revenue?
- Which stores perform best?
- Which customer segments contribute the most?
- Which business areas require further investigation?

---

# Project Objectives

The dashboard is designed to help management:

- Monitor overall sales performance
- Track monthly revenue trends
- Identify top-performing products and brands
- Evaluate store performance
- Measure salesperson contribution
- Analyze customer purchasing behavior
- Support data-driven decision-making

---

# Dataset Information

The project uses a retail sales dataset organized into a Star Schema consisting of one fact table and multiple dimension tables.

### Fact Table

- Fact Sales

### Dimension Tables

- Customers
- Products
- Stores
- Salespersons
- Campaigns
- Dates

---

## Data Scope

Although the dataset contains transaction records for **December 2024**, the analysis in this project is intentionally limited to **January–November 2024**.

The December data was excluded because the transactions were incomplete, which could lead to misleading monthly comparisons and inaccurate business insights.

To ensure consistency and reliability, all KPIs, visualizations, and business analyses are based only on complete monthly data.

---

# Tools & Technologies

| Category | Tools |
|----------|-------|
| Database | SQL Server |
| Data Cleaning | SQL |
| Data Validation | SQL |
| Data Modeling | Power BI |
| Data Visualization | Power BI |
| Calculations | DAX |
| Version Control | Git & GitHub |

---

# Project Workflow

Business Request

↓

Database Preparation

↓

SQL Data Cleaning

↓

SQL Data Validation

↓

Business Analysis

↓

Power BI Data Modeling

↓

DAX Measures

↓

Dashboard Development

↓

Business Insights

↓

Business Recommendations

---

# Dashboard Features

## 1. Sales Overview

KPIs

- Total Sales
- Total Orders
- Average Order Value
- Total Customers
- Month-over-Month Growth

Visualizations

- Monthly Sales Trend
- Sales by Product Category
- Top 10 Stores
- Sales by Store Type
- Top 10 Products

---

## 2. Product Detail

KPIs

- Total Sales
- Average Order Value
- Top Brand
- Top Selling Product

Visualizations

- Monthly Sales Trend
- Top 10 Salespersons
- Top 10 Brands
- Top 10 Products

---

## 3. Customer Detail

KPIs

- Total Customers
- Average Revenue per Customer
- Top Customer
- Top Customer Segment

Visualizations

- Monthly Sales Trend
- Customer Distribution
- Top 10 Customers
- Sales by Customer City

---

# Key Business Insights

- The company generated **$2.69B** in total revenue from **978K orders** across **100K customers**.
- Revenue increased steadily from January through October before declining by 12.19% in November.
- Running Shoes was the highest-performing product, while Nike generated the highest brand revenue.
- Revenue distribution across product categories, store types, and customer segments remained relatively balanced.
- NeoStore achieved the highest sales among all stores.
- Online Shopper generated the highest average customer revenue.

For detailed findings, please refer to:

**Documentation/Business_Insights.md**

---

# Business Recommendations

Based on the dashboard findings, several strategic recommendations were proposed, including:

- Investigate the November sales decline.
- Increase revenue through customer retention and cross-selling initiatives.
- Benchmark operational practices from top-performing stores.
- Strengthen strategic partnerships with leading brands.
- Standardize best practices across the sales organization.

Detailed recommendations are available in:

**Documentation/Business_Recommendations.md**

---

# Repository Structure

```
Retail-Sales-Dashboard
│
├── Dashboard
│   ├── Retail Sales Dashboard.pbix
│   └── Dashboard Preview.pdf
│
├── SQL
│   ├── 01_Database_Setup.sql
│   ├── 02_Data_Cleaning.sql
│   ├── 03_Data_Validation.sql
│   └── 04_Business_Analysis.sql
│
├── Documentation
│   ├── Business_Request.md
│   ├── Business_Insights.md
│   ├── Business_Recommendations.md
│   └── Data_Model.md
│
├── Images
│   ├── sales_overview.png
│   ├── product_detail.png
│   ├── customer_detail.png
│   └── data_model.png
│
└── README.md
```

---

# Skills Demonstrated

- SQL Data Cleaning
- SQL Data Validation
- Business Analysis
- Data Modeling
- DAX
- Power BI Dashboard Development
- Data Visualization
- Business Storytelling
- Business Recommendation

---

# Author

**Nurul Azizah**

Fresh Graduate | Data Analyst

- SQL Server
- Power BI
- Microsoft Excel
- Looker Studio
- Data Visualization
- Business Intelligence