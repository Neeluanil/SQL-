--table creation
CREATE TABLE public.superstore (row_id INTEGER,order_id VARCHAR(100),order_date DATE,ship_date DATE,ship_mode VARCHAR(100),customer_id VARCHAR(100),customer_name VARCHAR(100),segment VARCHAR(100),country VARCHAR(100),city VARCHAR(100),state VARCHAR(100),postal_code INTEGER,region VARCHAR(100),product_id VARCHAR(100),category VARCHAR(100),sub_category VARCHAR(100),product_name VARCHAR(300),sales NUMERIC(12,4),quantity INTEGER,discount NUMERIC(12,4),profit NUMERIC(12,4));
SELECT * FROM public.superstore;
--csv file import
COPY public.superstore
FROM 'C:\Sample - Superstore1.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

SELECT * FROM public.superstore;
-- 1
SELECT * FROM public.superstore 
WHERE sales >500 
ORDER BY order_date,sales;
--2
SELECT * FROM public.superstore WHERE customer_name = 'Pete Kriz';
--3 
SELECT * FROM (SELECT *, row_number() OVER (ORDER BY sales DESC) AS rn FROM public.superstore )
WHERE rn <=5;

