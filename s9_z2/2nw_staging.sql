CREATE SCHEMA IF NOT EXISTS silver;

CREATE OR REPLACE VIEW silver.stg_categories AS
SELECT category_id, category_name, description
FROM bronze.categories;

CREATE OR REPLACE VIEW silver.stg_suppliers AS
SELECT supplier_id, company_name, contact_name, contact_title,
       city, region, postal_code, country, phone
FROM bronze.suppliers;

CREATE OR REPLACE VIEW silver.stg_products AS
SELECT product_id, product_name, supplier_id, category_id,
       quantity_per_unit, unit_price, units_in_stock,
       units_on_order, reorder_level,
       (discontinued = 1) AS discontinued
FROM bronze.products;

CREATE OR REPLACE VIEW silver.stg_customers AS
SELECT customer_id, company_name, contact_name, contact_title,
       city, region, postal_code, country, phone
FROM bronze.customers;

CREATE OR REPLACE VIEW silver.stg_employees AS
SELECT employee_id, last_name, first_name, title, title_of_courtesy,
       birth_date, hire_date, city, region, postal_code, country, reports_to
FROM bronze.employees;

CREATE OR REPLACE VIEW silver.stg_shippers AS
SELECT shipper_id, company_name, phone
FROM bronze.shippers;

CREATE OR REPLACE VIEW silver.stg_orders AS
SELECT order_id, customer_id, employee_id, order_date, required_date,
       shipped_date, ship_via, freight, ship_city, ship_country
FROM bronze.orders;

CREATE OR REPLACE VIEW silver.stg_order_details AS
SELECT order_id, product_id, unit_price, quantity, discount
FROM bronze.order_details;