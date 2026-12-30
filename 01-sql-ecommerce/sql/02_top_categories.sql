-- Which product categories generate the most revenue?
-- pct_of_total is calculated over all categories, not only the 10 shown.
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name, 'unknown') AS category,
    COUNT(*) AS units,
    ROUND(SUM(i.price), 0) AS revenue,
    ROUND(AVG(i.price), 2) AS avg_price,
    ROUND(100.0 * SUM(i.price) / SUM(SUM(i.price)) OVER (), 2) AS pct_of_total
FROM olist_order_items_dataset i
JOIN olist_orders_dataset o ON o.order_id = i.order_id
JOIN olist_products_dataset p ON p.product_id = i.product_id
LEFT JOIN product_category_name_translation t
    ON t.product_category_name = p.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY revenue DESC
LIMIT 10;