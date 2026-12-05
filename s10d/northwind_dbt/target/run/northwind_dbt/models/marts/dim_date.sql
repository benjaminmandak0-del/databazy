
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_date__dbt_tmp"
  
  
    as
  
  (
    SELECT DISTINCT
    TO_CHAR(order_date, 'YYYYMMDD')::INT AS date_id,
    order_date::DATE AS full_date,
    EXTRACT(YEAR FROM order_date)::INT AS year,
    EXTRACT(QUARTER FROM order_date)::INT AS quarter,
    EXTRACT(MONTH FROM order_date)::INT AS month,
    TRIM(TO_CHAR(order_date, 'Month')) AS month_name,
    EXTRACT(DAY FROM order_date)::INT AS day,
    EXTRACT(ISODOW FROM order_date)::INT AS day_of_week,
    TRIM(TO_CHAR(order_date, 'Day')) AS day_name
FROM "northwind_dbt"."dbt_silver"."stg_orders"
WHERE order_date IS NOT NULL
  );
  