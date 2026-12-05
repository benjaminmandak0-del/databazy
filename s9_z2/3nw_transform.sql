CREATE SCHEMA IF NOT EXISTS gold;

DROP TABLE IF EXISTS gold.fact_order_details;
DROP TABLE IF EXISTS gold.dim_products;
DROP TABLE IF EXISTS gold.dim_categories;
DROP TABLE IF EXISTS gold.dim_suppliers;
DROP TABLE IF EXISTS gold.dim_customers;
DROP TABLE IF EXISTS gold.dim_employees;
DROP TABLE IF EXISTS gold.dim_date;

CREATE TABLE gold.dim_date (
    date_id     INT PRIMARY KEY,   
    full_date   DATE NOT NULL,
    day         INT NOT NULL,
    month       INT NOT NULL,
    year        INT NOT NULL,
    day_of_week INT NOT NULL,
    day_name    VARCHAR(20) NOT NULL,
    week        INT NOT NULL,
    month_name  VARCHAR(20) NOT NULL,
    quarter     INT NOT NULL
);

CREATE TABLE gold.dim_categories (
    category_id   INT PRIMARY KEY,
    category_name VARCHAR(50),
    description   TEXT
);

CREATE TABLE gold.dim_suppliers (
    supplier_id  INT PRIMARY KEY,
    company_name VARCHAR(100),
    contact_name VARCHAR(100),
    city         VARCHAR(100),
    region       VARCHAR(50),
    country      VARCHAR(50)
);

CREATE TABLE gold.dim_products (
    product_id        INT PRIMARY KEY,
    product_name      VARCHAR(100),
    quantity_per_unit VARCHAR(50),
    unit_price        NUMERIC(10,2),
    discontinued      BOOLEAN,
    category_id       INT REFERENCES gold.dim_categories(category_id),
    supplier_id       INT REFERENCES gold.dim_suppliers(supplier_id)
);

CREATE TABLE gold.dim_customers (
    customer_id  VARCHAR(10) PRIMARY KEY,
    company_name VARCHAR(100),
    contact_name VARCHAR(100),
    contact_title VARCHAR(100),
    city         VARCHAR(100),
    region       VARCHAR(50),
    country      VARCHAR(50)
);

CREATE TABLE gold.dim_employees (
    employee_id INT PRIMARY KEY,
    first_name  VARCHAR(50),
    last_name   VARCHAR(50),
    title       VARCHAR(100),
    hire_date   DATE,
    city        VARCHAR(100),
    country     VARCHAR(50)
);

CREATE TABLE gold.fact_order_details (
    order_detail_id BIGSERIAL PRIMARY KEY,
    order_id    INT NOT NULL,
    product_id  INT NOT NULL REFERENCES gold.dim_products(product_id),
    customer_id VARCHAR(10) REFERENCES gold.dim_customers(customer_id),
    employee_id INT REFERENCES gold.dim_employees(employee_id),
    date_id     INT NOT NULL REFERENCES gold.dim_date(date_id),
    unit_price  NUMERIC(10,2) NOT NULL,
    quantity    INT NOT NULL,
    discount    NUMERIC(4,2) NOT NULL,
    total_price NUMERIC(12,2) NOT NULL
);

CREATE INDEX ON gold.dim_products(category_id);
CREATE INDEX ON gold.dim_products(supplier_id);
CREATE INDEX ON gold.fact_order_details(product_id);
CREATE INDEX ON gold.fact_order_details(customer_id);
CREATE INDEX ON gold.fact_order_details(employee_id);
CREATE INDEX ON gold.fact_order_details(date_id);

INSERT INTO gold.dim_date
SELECT
    TO_CHAR(d, 'YYYYMMDD')::INT,
    d::DATE,
    EXTRACT(day FROM d)::INT,
    EXTRACT(month FROM d)::INT,
    EXTRACT(year FROM d)::INT,
    EXTRACT(isodow FROM d)::INT,
    TRIM(TO_CHAR(d, 'Day')),
    EXTRACT(week FROM d)::INT,
    TRIM(TO_CHAR(d, 'Month')),
    EXTRACT(quarter FROM d)::INT
FROM GENERATE_SERIES(
        (SELECT MIN(order_date) FROM silver.stg_orders),
        (SELECT MAX(order_date) FROM silver.stg_orders),
        INTERVAL '1 day'
     ) AS gs(d);

INSERT INTO gold.dim_categories
SELECT category_id, category_name, description
FROM silver.stg_categories;

INSERT INTO gold.dim_suppliers
SELECT supplier_id, company_name, contact_name, city, region, country
FROM silver.stg_suppliers;

INSERT INTO gold.dim_products
SELECT product_id, product_name, quantity_per_unit, unit_price,
       discontinued, category_id, supplier_id
FROM silver.stg_products;

INSERT INTO gold.dim_customers
SELECT customer_id, company_name, contact_name, contact_title,
       city, region, country
FROM silver.stg_customers;

INSERT INTO gold.dim_employees
SELECT employee_id, first_name, last_name, title, hire_date, city, country
FROM silver.stg_employees;

INSERT INTO gold.fact_order_details
    (order_id, product_id, customer_id, employee_id, date_id,
     unit_price, quantity, discount, total_price)
SELECT
    od.order_id,
    od.product_id,
    o.customer_id,
    o.employee_id,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT,
    od.unit_price,
    od.quantity,
    od.discount,
    ROUND(od.unit_price * od.quantity * (1 - od.discount), 2)
FROM silver.stg_order_details od
JOIN silver.stg_orders o ON o.order_id = od.order_id;

SELECT 'dim_date' t, COUNT(*) FROM gold.dim_date
UNION ALL SELECT 'dim_categories', COUNT(*) FROM gold.dim_categories
UNION ALL SELECT 'dim_suppliers', COUNT(*) FROM gold.dim_suppliers
UNION ALL SELECT 'dim_products', COUNT(*) FROM gold.dim_products
UNION ALL SELECT 'dim_customers', COUNT(*) FROM gold.dim_customers
UNION ALL SELECT 'dim_employees', COUNT(*) FROM gold.dim_employees
UNION ALL SELECT 'fact_order_details', COUNT(*) FROM gold.fact_order_details;