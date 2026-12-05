SELECT payment_method, COUNT(DISTINCT order_id) AS delivered_orders,
       ROUND(1.0 * SUM(total_cents) / COUNT(DISTINCT order_id)) AS average_order_value_cents
FROM delivered
GROUP BY payment_method
ORDER BY delivered_orders DESC, payment_method;
