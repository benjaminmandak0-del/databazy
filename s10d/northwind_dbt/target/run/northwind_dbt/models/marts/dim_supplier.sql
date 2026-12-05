
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_supplier__dbt_tmp"
  
  
    as
  
  (
    SELECT
    supplier_id,
    supplier_name,
    contact_name,
    city,
    country,
    phone
FROM "northwind_dbt"."dbt_silver"."stg_suppliers"
  );
  