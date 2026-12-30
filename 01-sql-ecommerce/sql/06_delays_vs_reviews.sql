-- Do late deliveries affect customer satisfaction?
SELECT
    CASE
        WHEN CAST(o.order_delivered_customer_date AS DATE)
            > CAST(o.order_estimated_delivery_date AS DATE) THEN 'Late'
        ELSE 'On time'
    END AS delivery_status,
    COUNT(*) AS reviews,
    ROUND(AVG(r.review_score), 2) AS avg_score,
    ROUND(100.0 * COUNT(*) FILTER (WHERE r.review_score = 1) / COUNT(*), 1) AS one_star_pct
FROM olist_orders_dataset o
JOIN olist_order_reviews_dataset r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 1
ORDER BY 1 DESC;