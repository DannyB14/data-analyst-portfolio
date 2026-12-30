-- Does satisfaction keep falling as the delay gets longer?
WITH late_orders AS (
    SELECT
        order_id,
        DATE_DIFF('day',
            CAST(order_estimated_delivery_date AS DATE),
            CAST(order_delivered_customer_date AS DATE)) AS days_late
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
      AND CAST(order_delivered_customer_date AS DATE) > CAST(order_estimated_delivery_date AS DATE)
),
order_reviews AS (
    -- One row per order, so orders with several reviews are not counted twice
    SELECT order_id, AVG(review_score) AS score
    FROM olist_order_reviews_dataset
    GROUP BY order_id
)
SELECT
    CASE
        WHEN l.days_late <= 5 THEN '1. 1-5 days'
        WHEN l.days_late <= 15 THEN '2. 6-15 days'
        ELSE '3. More than 15 days'
    END AS delay_range,
    COUNT(*) AS late_orders,
    ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 2) AS pct_of_late_orders,
    ROUND(AVG(r.score), 2) AS avg_score
FROM late_orders l
LEFT JOIN order_reviews r ON r.order_id = l.order_id
GROUP BY 1
ORDER BY 1;