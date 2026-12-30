-- How often do deliveries arrive late?
-- Dates are compared without time: the estimated date is stored at 00:00,
-- so same-day deliveries would otherwise be counted as late.
SELECT
    COUNT(*) AS delivered_orders,
    COUNT(*) FILTER (WHERE delivered_date > estimated_date) AS late_orders,
    ROUND(100.0 * COUNT(*) FILTER (WHERE delivered_date > estimated_date) / COUNT(*), 2) AS late_rate_pct
FROM (
    SELECT
        CAST(order_delivered_customer_date AS DATE) AS delivered_date,
        CAST(order_estimated_delivery_date AS DATE) AS estimated_date
    FROM olist_orders_dataset
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
) AS deliveries;