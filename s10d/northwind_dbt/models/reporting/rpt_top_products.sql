SELECT
    p.product_id,
    p.product_name,
    c.category_name,
    SUM(f.quantity) AS units_sold,
    ROUND(SUM(f.total_amount), 2) AS total_revenue
FROM {{ ref('fact_order_detail') }} f
JOIN {{ ref('dim_product') }} p ON p.product_id = f.product_id
LEFT JOIN {{ ref('dim_category') }} c ON c.category_id = p.category_id
GROUP BY p.product_id, p.product_name, c.category_name
ORDER BY total_revenue DESC
