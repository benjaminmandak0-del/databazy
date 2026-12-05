
  
    

  create  table "northwind_dbt"."dbt_gold"."fact_order_detail__dbt_tmp"
  
  
    as
  
  (
    

SELECT
    od.order_detail_id,
    od.order_id,
    o.customer_id,
    od.product_id,
    o.employee_id,
    o.shipper_id,
    TO_CHAR(o.order_date, 'YYYYMMDD')::INT AS date_id,
    od.quantity,
    p.price AS unit_price,
    (od.quantity * p.price)::NUMERIC(12, 2) AS total_amount
FROM "northwind_dbt"."dbt_silver"."stg_order_details" od
JOIN "northwind_dbt"."dbt_silver"."stg_orders" o ON o.order_id = od.order_id
JOIN "northwind_dbt"."dbt_gold"."dim_product" p ON p.product_id = od.product_id
  );
  