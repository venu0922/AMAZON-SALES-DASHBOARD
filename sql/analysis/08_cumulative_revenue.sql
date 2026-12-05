SELECT substr(order_date, 1, 7) AS month, SUM(revenue_cents) AS monthly_revenue_cents,
       SUM(SUM(revenue_cents)) OVER (ORDER BY substr(order_date, 1, 7)
           ROWS UNBOUNDED PRECEDING) AS cumulative_revenue_cents
FROM delivered
GROUP BY month
ORDER BY month;
