SELECT
    supplier_id,
    supplier_name,
    contact_name,
    city,
    country,
    phone
FROM {{ ref('stg_suppliers') }}
