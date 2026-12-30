-- Run using psql from the root of the project, after 01_database_schema.sql.
-- In pgAdmin, use Import/Export Data instead of the psql-only \copy commands.
-- Import into empty tables. Place the original CSVs in the data/ directory.
\set ON_ERROR_STOP on
BEGIN;
\copy books(book_id,title,author,genre,published_year,price,stock) FROM 'data/Books.csv' CSV HEADER
\copy customers(customer_id,name,email,phone,city,country) FROM 'data/Customers.csv' CSV HEADER
\copy orders(order_id,customer_id,book_id,order_date,quantity,total_amount) FROM 'data/Orders.csv' CSV HEADER

-- Synchronize SERIAL sequences after importing explicit IDs.
SELECT setval(pg_get_serial_sequence('books','book_id'), COALESCE(MAX(book_id),1), COUNT(*) > 0) FROM books;
SELECT setval(pg_get_serial_sequence('customers','customer_id'), COALESCE(MAX(customer_id),1), COUNT(*) > 0) FROM customers;
SELECT setval(pg_get_serial_sequence('orders','order_id'), COALESCE(MAX(order_id),1), COUNT(*) > 0) FROM orders;
COMMIT;
