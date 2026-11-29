
CREATE SCHEMA IF NOT EXISTS bronze;
CREATE SCHEMA IF NOT EXISTS silver;
CREATE SCHEMA IF NOT EXISTS gold;

DROP TABLE IF EXISTS bronze.order_details, bronze.orders, bronze.products,
    bronze.customers, bronze.employees, bronze.suppliers,
    bronze.categories, bronze.shippers CASCADE;

CREATE TABLE bronze.categories (
    category_id   INT,
    category_name VARCHAR(50),
    description   TEXT
);

CREATE TABLE bronze.suppliers (
    supplier_id   INT,
    company_name  VARCHAR(100),
    contact_name  VARCHAR(100),
    contact_title VARCHAR(100),
    address       VARCHAR(200),
    city          VARCHAR(100),
    region        VARCHAR(50),
    postal_code   VARCHAR(20),
    country       VARCHAR(50),
    phone         VARCHAR(50),
    fax           VARCHAR(50),
    homepage      TEXT
);

CREATE TABLE bronze.products (
    product_id        INT,
    product_name      VARCHAR(100),
    supplier_id       INT,
    category_id       INT,
    quantity_per_unit VARCHAR(50),
    unit_price        NUMERIC(10,2),
    units_in_stock    INT,
    units_on_order    INT,
    reorder_level     INT,
    discontinued      INT
);

CREATE TABLE bronze.customers (
    customer_id   VARCHAR(10),
    company_name  VARCHAR(100),
    contact_name  VARCHAR(100),
    contact_title VARCHAR(100),
    address       VARCHAR(200),
    city          VARCHAR(100),
    region        VARCHAR(50),
    postal_code   VARCHAR(20),
    country       VARCHAR(50),
    phone         VARCHAR(50),
    fax           VARCHAR(50)
);

CREATE TABLE bronze.employees (
    employee_id      INT,
    last_name        VARCHAR(50),
    first_name       VARCHAR(50),
    title            VARCHAR(100),
    title_of_courtesy VARCHAR(25),
    birth_date       DATE,
    hire_date        DATE,
    address          VARCHAR(200),
    city             VARCHAR(100),
    region           VARCHAR(50),
    postal_code      VARCHAR(20),
    country          VARCHAR(50),
    home_phone       VARCHAR(50),
    extension        VARCHAR(10),
    notes            TEXT,
    reports_to       INT
);

CREATE TABLE bronze.shippers (
    shipper_id   INT,
    company_name VARCHAR(100),
    phone        VARCHAR(50)
);

CREATE TABLE bronze.orders (
    order_id         INT,
    customer_id      VARCHAR(10),
    employee_id      INT,
    order_date       DATE,
    required_date    DATE,
    shipped_date     DATE,
    ship_via         INT,
    freight          NUMERIC(10,2),
    ship_name        VARCHAR(100),
    ship_address     VARCHAR(200),
    ship_city        VARCHAR(100),
    ship_region      VARCHAR(50),
    ship_postal_code VARCHAR(20),
    ship_country     VARCHAR(50)
);

CREATE TABLE bronze.order_details (
    order_id   INT,
    product_id INT,
    unit_price NUMERIC(10,2),
    quantity   INT,
    discount   NUMERIC(4,2)
);


\copy bronze.categories     FROM 'categories.csv'     WITH (FORMAT csv, HEADER true, NULL '')
\copy bronze.suppliers      FROM 'suppliers.csv'      WITH (FORMAT csv, HEADER true, NULL '')
\copy bronze.products       FROM 'products.csv'       WITH (FORMAT csv, HEADER true, NULL '')
\copy bronze.customers      FROM 'customers.csv'      WITH (FORMAT csv, HEADER true, NULL '')
\copy bronze.employees      FROM 'employees.csv'      WITH (FORMAT csv, HEADER true, NULL '')
\copy bronze.shippers       FROM 'shippers.csv'       WITH (FORMAT csv, HEADER true, NULL '')
\copy bronze.orders         FROM 'orders.csv'         WITH (FORMAT csv, HEADER true, NULL '')
\copy bronze.order_details  FROM 'order_details.csv'  WITH (FORMAT csv, HEADER true, NULL '')


SELECT 'categories' t, COUNT(*) FROM bronze.categories
UNION ALL SELECT 'suppliers', COUNT(*) FROM bronze.suppliers
UNION ALL SELECT 'products', COUNT(*) FROM bronze.products
UNION ALL SELECT 'customers', COUNT(*) FROM bronze.customers
UNION ALL SELECT 'employees', COUNT(*) FROM bronze.employees
UNION ALL SELECT 'shippers', COUNT(*) FROM bronze.shippers
UNION ALL SELECT 'orders', COUNT(*) FROM bronze.orders
UNION ALL SELECT 'order_details', COUNT(*) FROM bronze.order_details;