
  
    

  create  table "northwind_dbt"."dbt_gold"."dim_employee__dbt_tmp"
  
  
    as
  
  (
    SELECT
    employee_id,
    first_name,
    last_name,
    first_name || ' ' || last_name AS full_name,
    birth_date
FROM "northwind_dbt"."dbt_silver"."stg_employees"
  );
  