SELECT order_date, COUNT(DISTINCT order_id) AS delivered_orders,
       SUM(revenue_cents) AS merchandise_revenue_cents
FROM delivered
GROUP BY order_date
ORDER BY merchandise_revenue_cents DESC, order_date
LIMIT 10;
