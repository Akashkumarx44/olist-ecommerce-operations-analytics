-- Summary by seller priority category.
-- Counts are seller-attributed, not unique platform orders.
WITH seller_orders AS (
    SELECT
        oi.seller_id,
        o.order_id,
        CASE
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1
            ELSE 0
        END AS late_flag
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
    GROUP BY oi.seller_id, o.order_id, late_flag
),
seller_summary AS (
    SELECT
        seller_id,
        COUNT(*) AS total_orders,
        SUM(late_flag) AS late_orders,
        SUM(late_flag) * 100.0 / COUNT(*) AS late_rate
    FROM seller_orders
    GROUP BY seller_id
),
seller_performance AS (
    SELECT
        seller_id,
        total_orders,
        late_orders,
        CASE
            WHEN total_orders < 100 THEN 'Low Volume'
            WHEN late_rate > 8.11 THEN 'High Priority'
            ELSE 'Maintain'
        END AS priority_category
    FROM seller_summary
)
SELECT
    priority_category,
    COUNT(*) AS seller_count,
    SUM(total_orders) AS total_orders,
    SUM(late_orders) AS late_orders
FROM seller_performance
GROUP BY priority_category
ORDER BY seller_count DESC;
