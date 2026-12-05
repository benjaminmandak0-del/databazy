
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_category__dbt_tmp"
  
  
    as
  
  (
    SELECT
    category_id,
    category_name,
    description
FROM "northwind_dbt"."dbt_silver"."stg_categories"
  );
  