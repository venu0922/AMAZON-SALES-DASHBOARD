SELECT ROUND(100.0 * discount, 2) AS discount_pct, SUM(quantity) AS delivered_units,
       SUM(revenue_cents) AS merchandise_revenue_cents
FROM delivered
GROUP BY discount
ORDER BY discount;
