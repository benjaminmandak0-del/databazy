
  create view "northwind_dbt"."dbt_reporting"."rpt_sales_by_month__dbt_tmp"
    
    
  as (
    SELECT
    DATE_TRUNC('month', d.full_date) AS order_month,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS units_sold,
    ROUND(SUM(f.total_amount), 2) AS total_revenue
FROM "northwind_dbt"."dbt_gold"."fact_order_detail" f
JOIN "northwind_dbt"."dbt_gold"."dim_date" d ON d.date_id = f.date_id
GROUP BY DATE_TRUNC('month', d.full_date)
  );