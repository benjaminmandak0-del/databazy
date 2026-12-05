
  create view "northwind_dbt"."dbt_silver"."stg_products__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(productid)::INT AS product_id,
    TRIM(productname) AS product_name,
    TRIM(supplierid)::INT AS supplier_id,
    TRIM(categoryid)::INT AS category_id,
    TRIM(unit) AS unit,
    NULLIF(TRIM(price), '')::NUMERIC(10, 2) AS price
FROM "northwind_dbt"."bronze"."products"
  );