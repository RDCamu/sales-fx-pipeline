

SELECT * FROM online_retail_ii
LIMIT 2


CREATE TABLE retail.invoices (
	invoice_id	integer PRIMARY KEY,
	invoice_date date NOT NULL,
	customer_id integer NOT NULL REFERENCES retail.customers (customer_id)
	)
	

CREATE TABLE retail.customers
	customer_id integer PRIMARY KEY,
	country_id text REFERENCES  retail.countries
	

CREATE TABLE retail.products
	product_id integer PRIMARY KEY,
	stock_code text NOT NULL UNIQUE,
	description text

CREATE TABLE retail.order_items
	ORDER