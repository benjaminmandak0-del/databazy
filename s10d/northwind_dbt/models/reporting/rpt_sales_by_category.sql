SELECT
    COALESCE(c.category_name, 'unknown') AS category_name,
    COUNT(DISTINCT f.order_id) AS order_count,
    SUM(f.quantity) AS units_sold,
    ROUND(SUM(f.total_amount), 2) AS total_revenue
FROM {{ ref('fact_order_detail') }} f
JOIN {{ ref('dim_product') }} p ON p.product_id = f.product_id
LEFT JOIN {{ ref('dim_category') }} c ON c.category_id = p.category_id
GROUP BY COALESCE(c.category_name, 'unknown')
