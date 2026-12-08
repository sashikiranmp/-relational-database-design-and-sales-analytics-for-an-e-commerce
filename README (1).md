# Relational Database Design and Sales Analytics for an E-commerce

**Course:** CIS 556 – Database Systems, Fall 2026, University of Michigan-Dearborn

## Project Overview

This project uses the Brazilian E-Commerce Public Dataset by Olist to design a relational database in PostgreSQL and analyze e-commerce activity. The database links customer, seller, order, product, payment, review and geographic data.

The goal is to apply CIS 556 concepts end to end: ER modeling, ER-to-relational mapping, normalization, primary/foreign keys and integrity constraints, data loading and cleaning, SQL queries (joins, aggregation, subqueries, CTEs, views, window functions), indexing and query optimization.

## Team Members and Responsibilities

| Member | Responsibilities |
|---|---|
| Aditi Gangrade | Coordination, project scope, ER diagram, schema (CREATE TABLE and constraints), data loading, indexing and EXPLAIN ANALYZE |
| Sashi Kiran Manupati | Data acquisition and data dictionary, data cleaning, key matching across files, analytical SQL queries |
| Rishi Priya Nanimoina | Exploratory data analysis, ER-to-relational mapping, functional dependencies and normalization, integrity tests, relational algebra, final report |

## Dataset

**Source:** [Brazilian E-Commerce Public Dataset by Olist (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce), licensed CC BY-NC-SA 4.0.

The dataset contains 99,441 anonymized orders placed between 2016 and 2018, split into nine CSV files.

| Table | Rows |
|---|---:|
| Customers | 99,441 |
| Sellers | 3,095 |
| Orders | 99,441 |
| Order items | 112,650 |
| Order payments | 103,886 |
| Order reviews | 99,224 |
| Products | 32,951 |
| Geolocation | 1,000,163 |
| Product category translation | 71 |
| **Total** | **1,550,922** |

> Row counts are from the raw CSV files and should match `SELECT COUNT(*)` after loading.

## Project Structure

```
.
├── data/                              # nine Olist CSV files
├── docs/
│   └── er_diagram.pdf
├── sql/
│   ├── 00_create_database.sql
│   ├── 01_create_tables.sql
│   ├── 02_load_data.sql
│   ├── 03_view_tables.sql
│   ├── customer_seller_analysis.sql
│   ├── delivery_review_analysis.sql
│   └── sales_revenue_analysis.sql
└── README.md
```

## Database Setup

### Requirements

- PostgreSQL 14 or later, with `psql` or pgAdmin
- Permission to create a database, tables and indexes
- The nine CSV files in `data/`

### 1. Create the database

```bash
psql -U postgres -f sql/00_create_database.sql
```

### 2. Create the tables

```bash
psql -U postgres -d cis556_project -f sql/01_create_tables.sql
```

### 3. Load the data

Run from the repository root so the relative paths resolve. The script uses client-side `\copy`, so no absolute paths are needed:

```bash
psql -U postgres -d cis556_project -f sql/02_load_data.sql
```

Tables load in dependency order (parent tables before the tables that reference them), for example:

```sql
\copy olist_customers FROM 'data/olist_customers_dataset.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
```

### 4. Verify the load

```sql
SELECT COUNT(*) FROM olist_orders;   -- expected: 99441
```

### 5. Run the analysis

```bash
psql -U postgres -d cis556_project -f sql/customer_seller_analysis.sql
psql -U postgres -d cis556_project -f sql/delivery_review_analysis.sql
psql -U postgres -d cis556_project -f sql/sales_revenue_analysis.sql
```

All scripts can also be run in the pgAdmin Query Tool.

## Schema Design

### Keys

| Table | Primary key | Foreign keys |
|---|---|---|
| olist_customers | customer_id | |
| olist_sellers | seller_id | |
| olist_orders | order_id | customer_id → olist_customers |
| olist_order_items | (order_id, order_item_id) | order_id → olist_orders, product_id → olist_products, seller_id → olist_sellers |
| olist_order_payments | (order_id, payment_sequential) | order_id → olist_orders |
| olist_order_reviews | (review_id, order_id) | order_id → olist_orders |
| olist_products | product_id | |
| olist_product_category_translation | product_category_name | |
| olist_geolocation | zip_code_prefix (after cleaning) | |

### Design notes

- `customer_id` identifies a customer per order; `customer_unique_id` identifies the actual person across orders.
- `review_id` alone is not unique in the source data, so reviews use a composite key.
- Geolocation has many rows per ZIP prefix in the raw data. It is reduced to one row per prefix (average latitude/longitude) so the prefix can serve as a key.
- Some ZIP prefixes in customers and sellers have no match in geolocation, and some product categories have no English translation. These are documented in the cleaning log rather than dropped.

## Analysis and Key Findings

### Customers and sellers
- São Paulo (SP) has the most customers (40,302 distinct) and sellers (1,849) of any state.

### Sales and revenue
- *Bed, bath and table* is the most frequently ordered category by item count.
- Credit cards account for about 73.92% of payment records.
- Total recorded payments are R$16,008,872.12 across all order statuses. This is gross payment volume, not net revenue or profit.

### Delivery and reviews
- Average delivery time for delivered orders with complete dates is about 12.56 days.
- Orders delivered within two weeks average a 4.35 review score; orders taking five weeks or longer average 1.97. Longer deliveries are associated with lower satisfaction.

## Indexing and Query Optimization

Indexes are created on frequently joined and filtered columns (for example `order_id`, `customer_id`, `seller_id`, `product_id` and `order_purchase_timestamp`). Query performance is compared with `EXPLAIN ANALYZE` before and after indexing; results are reported in the final report.

## Limitations

- Some delivery dates and product categories are missing; queries exclude or flag these rows as noted.
- Payment totals include canceled and undelivered orders unless filtered by status.
- The data covers 2016–2018 only, and 2016 and late 2018 are partial periods.

## Conclusion

The project shows how relational design and SQL turn nine separate files into a consistent, queryable database that answers business questions about customer and seller distribution, product sales, payment methods, delivery performance and customer satisfaction.

## References

- Olist. *Brazilian E-Commerce Public Dataset by Olist*. Kaggle. https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce
