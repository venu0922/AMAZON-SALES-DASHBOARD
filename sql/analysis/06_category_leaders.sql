WITH totals AS (
    SELECT category, product, SUM(revenue_cents) AS revenue
    FROM delivered
    GROUP BY category, product
), ranked AS (
    SELECT *, RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS position
    FROM totals
)
SELECT category, product, revenue AS merchandise_revenue_cents
FROM ranked
WHERE position = 1
ORDER BY category, product;
