-- When an order is late, how many days late is it?
WITH late_orders AS (
    SELECT
        DATE_DIFF('day',
            CAST(order_estimated_delivery_date AS DATE),
            CAST(order_delivered_customer_date AS DATE)) AS days_late
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
      AND CAST(order_delivered_customer_date AS DATE) > CAST(order_estimated_delivery_date AS DATE)
)
SELECT
    COUNT(*) AS late_orders,
    ROUND(AVG(days_late), 1) AS avg_days_late,
    MEDIAN(days_late) AS median_days_late,
    MAX(days_late) AS max_days_late
FROM late_orders;