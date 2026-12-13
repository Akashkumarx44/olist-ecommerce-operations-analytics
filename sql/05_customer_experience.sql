-- Average customer review score by delivery status.
-- Reviews are aggregated to order level before joining.
WITH review_by_order AS (
    SELECT order_id, AVG(review_score) AS avg_review_score
    FROM reviews
    GROUP BY order_id
),
order_delivery AS (
    SELECT
        o.order_id,
        CASE
            WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 'Late'
            ELSE 'On Time'
        END AS delivery_status,
        r.avg_review_score
    FROM orders o
    JOIN review_by_order r ON o.order_id = r.order_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
      AND o.order_estimated_delivery_date IS NOT NULL
)
SELECT
    delivery_status,
    COUNT(*) AS reviewed_orders,
    ROUND(AVG(avg_review_score), 2) AS avg_review_score
FROM order_delivery
GROUP BY delivery_status
ORDER BY delivery_status;
