-- How are orders and revenue evolving over time?
-- Delivered orders only. Late 2016 is excluded: it has only a handful of orders.
SELECT
    STRFTIME(CAST(o.order_purchase_timestamp AS TIMESTAMP), '%Y-%m') AS order_month,
    COUNT(DISTINCT o.order_id) AS orders,
    ROUND(SUM(i.price), 0) AS revenue,
    ROUND(SUM(i.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM olist_orders_dataset o
JOIN olist_order_items_dataset i ON i.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND CAST(o.order_purchase_timestamp AS DATE) >= DATE '2017-01-01'
GROUP BY 1
ORDER BY 1;