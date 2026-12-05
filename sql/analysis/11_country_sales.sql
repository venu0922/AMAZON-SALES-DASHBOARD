SELECT country, COUNT(DISTINCT order_id) AS delivered_orders,
       SUM(revenue_cents) AS merchandise_revenue_cents
FROM delivered
GROUP BY country
ORDER BY merchandise_revenue_cents DESC, country;
