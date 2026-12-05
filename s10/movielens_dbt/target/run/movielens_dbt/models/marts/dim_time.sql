
  
    

  create  table "movielens_dbt"."dbt_gold"."dim_time__dbt_tmp"
  
  
    as
  
  (
    SELECT DISTINCT
    TO_CHAR(rated_at, 'HH24MISS')::INT AS time_id,
    EXTRACT(HOUR FROM rated_at)::INT AS hour,
    EXTRACT(MINUTE FROM rated_at)::INT AS minute,
    EXTRACT(SECOND FROM rated_at)::INT AS second,
    TO_CHAR(rated_at, 'AM') AS am_pm
FROM "movielens_dbt"."dbt_silver"."stg_ratings"
WHERE rated_at IS NOT NULL
  );
  