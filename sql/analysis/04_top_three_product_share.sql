WITH product_sales AS (
    SELECT product, SUM(revenue_cents) AS revenue
    FROM delivered
    GROUP BY product
), ranked AS (
    SELECT revenue, ROW_NUMBER() OVER (ORDER BY revenue DESC, product) AS position
    FROM product_sales
)
SELECT SUM(CASE WHEN position <= 3 THEN revenue ELSE 0 END) AS top_three_revenue_cents,
       ROUND(100.0 * SUM(CASE WHEN position <= 3 THEN revenue ELSE 0 END)
             / NULLIF(SUM(revenue), 0), 2) AS top_three_share_pct
FROM ranked;
