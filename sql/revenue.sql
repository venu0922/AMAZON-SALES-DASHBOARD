SELECT
    COUNT(*) AS transaction_rows,
    COUNT(CASE WHEN status = 'Delivered' THEN 1 END) AS delivered_rows,
    SUM(total_cents) AS all_order_value_cents,
    SUM(CASE WHEN status = 'Delivered' THEN total_cents ELSE 0 END)
        AS delivered_order_value_cents,
    SUM(CASE WHEN status = 'Delivered'
             THEN total_cents - tax_cents - shipping_cents ELSE 0 END)
        AS delivered_merchandise_revenue_cents
FROM sales;
