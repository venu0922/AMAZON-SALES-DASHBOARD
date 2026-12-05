SELECT category, SUM(revenue_cents) AS merchandise_revenue_cents,
       ROUND(100.0 * SUM(revenue_cents) / NULLIF(SUM(SUM(revenue_cents)) OVER (), 0), 2)
           AS revenue_share_pct
FROM delivered
GROUP BY category
ORDER BY merchandise_revenue_cents DESC, category;
