# Data Model

## Overview

This project uses a **Star Schema** to organize retail sales data for analytical reporting in Power BI.

The model consists of one fact table containing transactional sales data and six dimension tables that provide descriptive business attributes.

---

![Data Model](../images/data_model.png)

---

## Fact Table

### fact_sales_normalized

Contains transactional sales records.

| Column | Description |
|---------|-------------|
| sales_sk | Sales Key |
| customer_sk | Customer Key |
| product_sk | Product Key |
| store_sk | Store Key |
| salesperson_sk | Salesperson Key |
| campaign_sk | Campaign Key |
| sales_date | Transaction Date |
| total_amount | Sales Amount |

---

## Dimension Tables

### dim_customers

Stores customer information such as customer name, location, and customer segment.

---

### dim_products

Stores product information including category, brand, and product name.

---

### dim_stores

Stores store information including store type and location.

---

### dim_salespersons

Stores salesperson information.

---

### dim_dates

Calendar table used for time intelligence calculations.

---

### dim_campaigns

Contains campaign information associated with sales transactions.

---

## Relationships

The Power BI model follows a one-to-many relationship between each dimension table and the fact table.

This design minimizes data redundancy while improving query performance and simplifying analytical reporting.

---

## Why Star Schema?

Using a Star Schema provides several advantages:

- Better query performance
- Simpler relationships
- Easier DAX calculations
- Scalable data model
- Standard best practice for BI solutions