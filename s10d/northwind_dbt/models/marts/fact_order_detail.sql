{{ config(
    indexes=[
        {'columns': ['order_id']},
        {'columns': ['customer_id']},
        {'columns': ['product_id']},
        {'columns': ['employee_id']},
        {'columns': ['shipper_id']},
        {'columns': ['date_id']}
    ]
) }}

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
FROM {{ ref('stg_order_details') }} od
JOIN {{ ref('stg_orders') }} o ON o.order_id = od.order_id
JOIN {{ ref('dim_product') }} p ON p.product_id = od.product_id
