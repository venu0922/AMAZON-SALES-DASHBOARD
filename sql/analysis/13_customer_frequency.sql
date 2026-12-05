WITH customers AS (
    SELECT customer_id, COUNT(DISTINCT order_id) AS orders, SUM(revenue_cents) AS revenue
    FROM delivered
    GROUP BY customer_id
)
SELECT CASE WHEN orders = 1 THEN 'One order' ELSE 'Repeat customer' END AS customer_group,
       COUNT(*) AS customers, SUM(orders) AS delivered_orders,
       SUM(revenue) AS merchandise_revenue_cents
FROM customers
GROUP BY customer_group
ORDER BY customer_group;
