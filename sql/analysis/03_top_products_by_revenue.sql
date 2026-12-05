SELECT product, SUM(revenue_cents) AS merchandise_revenue_cents
FROM delivered
GROUP BY product
ORDER BY merchandise_revenue_cents DESC, product
LIMIT 10;
