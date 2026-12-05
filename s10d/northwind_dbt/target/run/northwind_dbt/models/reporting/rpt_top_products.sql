
  create view "northwind_dbt"."dbt_reporting"."rpt_top_products__dbt_tmp"
    
    
  as (
    SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    SUM(f.quantity) AS units_sold,
    ROUND(SUM(f.total_amount), 2) AS total_revenue
FROM "northwind_dbt"."dbt_gold"."fact_order_detail" f
JOIN "northwind_dbt"."dbt_gold"."dim_product" p ON p.product_id = f.product_id
LEFT JOIN "northwind_dbt"."dbt_gold"."dim_category" c ON c.category_id = p.category_id
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY total_revenue DESC
  );