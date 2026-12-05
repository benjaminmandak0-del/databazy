
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_customer__dbt_tmp"
  
  
    as
  
  (
    SELECT
    customer_id,
    customer_name,
    contact_name,
    city,
    country
FROM "northwind_dbt"."dbt_silver"."stg_customers"
  );
  