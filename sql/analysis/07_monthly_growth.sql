WITH monthly AS (
    SELECT substr(order_date, 1, 7) AS month, SUM(revenue_cents) AS revenue
    FROM delivered
    GROUP BY month
)
SELECT m.month, m.revenue AS merchandise_revenue_cents,
       ROUND(100.0 * (m.revenue - p.revenue) / NULLIF(p.revenue, 0), 2) AS growth_pct
FROM monthly AS m
LEFT JOIN monthly AS p ON p.month = strftime('%Y-%m', m.month || '-01', '-1 month')
ORDER BY m.month;
