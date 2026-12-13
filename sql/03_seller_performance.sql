-- One row per seller-order combination; reviews aggregated per order first.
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
review_per_order AS (
    SELECT order_id, AVG(review_score) AS avg_review_score
    FROM reviews
    GROUP BY order_id
),
seller_summary AS (
    SELECT
        so.seller_id,
        COUNT(*) AS total_orders,
        SUM(so.late_flag) AS late_orders,
        ROUND(SUM(so.late_flag) * 100.0 / COUNT(*), 2) AS late_rate,
        ROUND(AVG(r.avg_review_score), 2) AS avg_review_score
    FROM seller_orders so
    LEFT JOIN review_per_order r ON so.order_id = r.order_id
    GROUP BY so.seller_id
)
SELECT
    seller_id,
    total_orders,
    late_orders,
    late_rate,
    avg_review_score,
    CASE
        WHEN total_orders < 100 THEN 'Low Volume'
        WHEN late_rate > 8.11 THEN 'High Priority'
        ELSE 'Maintain'
    END AS priority_category
FROM seller_summary
ORDER BY
    CASE
        WHEN total_orders >= 100 AND late_rate > 8.11 THEN 1
        WHEN total_orders >= 100 THEN 2
        ELSE 3
    END,
    late_rate DESC,
    total_orders DESC;
