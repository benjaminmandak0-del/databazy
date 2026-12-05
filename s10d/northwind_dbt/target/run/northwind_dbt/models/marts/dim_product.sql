
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_product__dbt_tmp"
  
  
    as
  
  (
    SELECT
    p.product_id,
    p.product_name,
    p.unit,
    p.price,
    p.category_id,
    p.supplier_id
FROM "northwind_dbt"."dbt_silver"."stg_products" p
LEFT JOIN "northwind_dbt"."dbt_silver"."stg_categories" c ON c.category_id = p.category_id
LEFT JOIN "northwind_dbt"."dbt_silver"."stg_suppliers" s ON s.supplier_id = p.supplier_id
  );
  