SELECT
    employee_id,
    first_name,
    last_name,
    first_name || ' ' || last_name AS full_name,
    birth_date
FROM {{ ref('stg_employees') }}
