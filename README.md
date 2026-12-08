# -relational-database-design-and-sales-analytics-for-an-e-commerce
Relational Database design and Sales analytics for an E-commerce
elational Database Design and Sales Analytics for an E-commerce
Course: CIS 556 – Database Systems, Fall 2026
Project Overview
This project uses the Brazilian E-Commerce Public Dataset by Olist to design a relational database and analyze e-commerce activity using PostgreSQL. The database connects customer, seller, order, product, payment, review and geographical information.

The objective is to apply database concepts learned in CIS 556, including ER modeling, relational schema design, primary and foreign keys, SQL joins, aggregate functions, common table expressions (CTEs), window functions and indexing.
Team Members
- Aditi Gangrade
- Rishi Priya Nanimoina
- Sashi Kiran Manupati
Dataset
The Brazilian E-Commerce Public Dataset by Olist contains 99,441 orders placed between 2016 and 2018.

Source: Brazilian E-Commerce Public Dataset by Olist
Dataset	Records
Customers	99,441
Sellers	3,095
Orders	99,441
Order items	112,650
Order payments	103,886
Order reviews	99,224
Products	32,951
Geolocation	1,000,163
Product category translation	73
Total	1,550,924


The supplied files are already in CSV format. Missing values and repeated geolocation observations are retained in the original dataset.
Project Structure
project/
├── data/                          
│   └── er_diagram.pdf             
├── sql/
│   ├── create_table.sql           
│   ├── load_data.sql             
│   ├── view_tables.sql           
│   ├── Customer&seller_analysis.sql
│   ├── Delivery&Review_analysis.sql
│   └── Sales&Revenue_analysis.sql
└── README.md
Database Setup and Execution
Requirements
- PostgreSQL and the psql command-line client, or pgAdmin
- Access to create a database, tables and indexes
- The nine CSV files in the data/ folder
1. Create the database and tables
Extract the project archive and open the project root directory.

Connect to PostgreSQL and execute the first statement in sql/create_table.sql:
CREATE DATABASE cis556_project;
Connect to the newly created cis556_project database. Execute the remaining CREATE TABLE and CREATE INDEX statements from sql/create_table.sql in that database. Do not execute CREATE DATABASE a second time.
2. Load the CSV files
The original sql/load_data.sql uses absolute file paths. Replace those paths with the actual locations of the CSV files on your computer before running the script. PostgreSQL must be able to read those files when using server-side COPY.

Alternatively, when using psql from the project root directory, replace the COPY statements with client-side commands such as:
\copy public.olist_customers FROM 'data/olist_customers_dataset.csv' WITH (FORMAT csv, HEADER true, ENCODING 'UTF8');
Apply the same approach to all nine files, preserving the loading order in load_data.sql so that referenced tables are populated before dependent tables.
3. Verify the imported data
Run sql/view_tables.sql to preview the tables. Use COUNT(*) to verify the number of records, for example:
SELECT COUNT(*) FROM olist_orders;
Expected result: 99,441 orders.
4. Run the analytical queries
From the project root directory, run:
psql -d cis556_project -f sql/view_tables.sql
psql -d cis556_project -f "sql/Customer&seller_analysis.sql"
psql -d cis556_project -f "sql/Delivery&Review_analysis.sql"
psql -d cis556_project -f "sql/Sales&Revenue_analysis.sql"
The queries can also be executed using the pgAdmin Query Tool while connected to the project database.
Analysis and Key Findings
Customer and Seller Analysis
- Identifies the states and cities with the most customers and sellers.
- São Paulo has 40,302 distinct customers and 1,849 sellers, the highest counts among Brazilian states in the dataset.
Sales and Revenue Analysis
- Identifies the most frequently ordered product categories and compares average item prices.
- Bed, bath and table is the most frequently ordered category by item count.
- Credit cards account for approximately 73.92% of payment records.
- The total recorded payment amount is R$16,008,872.12 across the dataset. This includes different order statuses and should not be interpreted as net profit or recognized revenue.
Delivery and Review Analysis
- Calculates purchase-to-approval time, delivery time and customer review scores.
- The average delivery duration for delivered orders with available dates is approximately 12.56 days.
- Orders delivered within two weeks have an average review score of approximately 4.35, while orders taking five weeks or longer have an average score of approximately 1.97. This shows an association between delivery duration and customer satisfaction.
Indexing and Limitations
The supplied schema creates seven indexes on frequently joined columns. Indexes can improve data retrieval, but their actual benefit depends on the query. No measured execution plans or benchmark timings are included in the supplied ZIP; performance improvements should be evaluated using EXPLAIN ANALYZE before and after indexing.

The current source schema does not declare composite primary keys for order items, payments and reviews. The proposed keys are (order_id, order_item_id), (order_id, payment_sequential) and (review_id, order_id), respectively. These changes should be applied consistently to the schema and ER diagram if the revised design is used.

The geolocation ZIP prefix is not unique, so it is not enforced as a foreign key. Some delivery dates and product categories are missing. These limitations should be considered when interpreting query results.
Conclusion
The project demonstrates how relational database design and SQL can transform separate e-commerce datasets into useful business information. The analysis provides insights into customer and seller distribution, product sales, payment methods, delivery performance and customer satisfaction.
