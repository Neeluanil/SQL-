--1
CREATE TABLE Suppilers(suppl_id serial PRIMARY KEY,suppl_name VARCHAR(50),city VARCHAR(50));
INSERT INTO public.suppilers(suppl_name,city) VALUES('ABC traders','Mumbai'),('Global Supplies','Delhi'),('Tech Distributors','Bangalore'),('Fresh Mart','Chennai'),('Quickwhole sale','Hyderabad');
SELECT * FROM public.suppilers;

CREATE TABLE products (product_id INTEGER PRIMARY KEY,product_name VARCHAR(50),category VARCHAR(50),price NUMERIC);
INSERT INTO public.products(product_id, product_name, category, price)VALUES
(101, 'Laptop', 'Electronics', 55000),
(102, 'Mouse', 'Electronics', 500),
(103, 'Keyboard', 'Electronics', 1200),
(104, 'Monitor', 'Electronics', 15000),
(105, 'Printer', 'Electronics', 18000);
SELECT * FROM public.products;
--2
CREATE TABLE iventory(inventory_id serial PRIMARY KEY,prod_id INT REFERENCES public.products(product_id),supplier_id INT REFERENCES public.suppilers(suppl_id),stock_quantity INT);
--3
INSERT INTO public.iventory(inventory_id, prod_id, supplier_id, stock_quantity)VALUES
(1, 101, 1, 10),
(2, 102, 1, 0),
(3, 103, 2, 25),
(4, 104, 2, 5),
(5, 105, 3, 0),
(6, 101, 3, 8),
(7, 102, 4, 50),
(8, 103, 4, 0),
(9, 104, 5, 12),
(10, 105, 5, 7);
SELECT * FROM public.iventory;
--4 
SELECT p.product_id,p.product_name FROM public.products p
JOIN public.iventory i ON p.product_id = i.prod_id WHERE i.stock_quantity = 0;
--5 
SELECT s.suppl_name,p.product_name,i.stock_quantity FROM public.suppilers s 
JOIN public.iventory i ON i.supplier_id = s.suppl_id 
JOIN public.products p ON i.prod_id = p.product_id;