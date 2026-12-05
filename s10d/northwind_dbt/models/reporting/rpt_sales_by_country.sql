SELECT
    cu.country,
    COUNT(DISTINCT cu.customer_id) AS customer_count,
    COUNT(DISTINCT f.order_id) AS order_count,
    ROUND(SUM(f.total_amount), 2) AS total_revenue
FROM {{ ref('fact_order_detail') }} f
JOIN {{ ref('dim_customer') }} cu ON cu.customer_id = f.customer_id
GROUP BY cu.country
