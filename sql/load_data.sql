-- please add the absolute path to the csv files in your local system before running the copy commands

copy public.olist_geolocation
from '/Users/sashikiran/Desktop/-relational-database-design-and-sales-analytics-for-an-e-commerce/data/olist_geolocation_dataset.csv'
WITH (FORMAT csv, HEADER true, delimiter ',', encoding 'UTF8');

copy public.Olist_seller
from '/Users/sashikiran/Desktop/-relational-database-design-and-sales-analytics-for-an-e-commerce/data/olist_sellers_dataset.csv'
WITH (FORMAT csv, HEADER true, delimiter ',', encoding 'UTF8');

copy public.olist_Customers
from '/Users/sashikiran/Desktop/-relational-database-design-and-sales-analytics-for-an-e-commerce/data/olist_customers_dataset.csv'
WITH (FORMAT csv, HEADER true, delimiter ',', encoding 'UTF8');

copy public.olist_orders
from '/Users/sashikiran/Desktop/-relational-database-design-and-sales-analytics-for-an-e-commerce/data/olist_orders_dataset.csv'
WITH (FORMAT csv, HEADER true, delimiter ',', encoding 'UTF8');

copy public.olist_order_reviews
from '/Users/sashikiran/Desktop/-relational-database-design-and-sales-analytics-for-an-e-commerce/data/olist_order_reviews_dataset.csv'
WITH (FORMAT csv, HEADER true, delimiter ',', encoding 'UTF8');

copy public.olist_order_payments
from '/Users/sashikiran/Desktop/-relational-database-design-and-sales-analytics-for-an-e-commerce/data/olist_order_payments_dataset.csv'
WITH (FORMAT csv, HEADER true, delimiter ',', encoding 'UTF8');

copy public.olist_product_name_translation
from '/Users/sashikiran/Desktop/-relational-database-design-and-sales-analytics-for-an-e-commerce/data/product_category_name_translation.csv'
WITH (FORMAT csv, HEADER true, delimiter ',', encoding 'UTF8');

copy public.olist_products
from '/Users/sashikiran/Desktop/-relational-database-design-and-sales-analytics-for-an-e-commerce/data/olist_products_dataset.csv'
WITH (FORMAT csv, HEADER true, delimiter ',', encoding 'UTF8');

copy public.olist_order_items
from '/Users/sashikiran/Desktop/-relational-database-design-and-sales-analytics-for-an-e-commerce/data/olist_order_items_dataset.csv'
WITH (FORMAT csv, HEADER true, delimiter ',', encoding 'UTF8');