
  create view "northwind_dbt"."dbt_reporting"."rpt_sales_by_country__dbt_tmp"
    
    
  as (
    SELECT
    cu.country,
    COUNT(DISTINCT cu.customer_id) AS customer_count,
    COUNT(DISTINCT f.order_id) AS order_count,
    ROUND(SUM(f.total_amount), 2) AS total_revenue
FROM "northwind_dbt"."dbt_gold"."fact_order_detail" f
JOIN "northwind_dbt"."dbt_gold"."dim_customer" cu ON cu.customer_id = f.customer_id
GROUP BY cu.country
  );