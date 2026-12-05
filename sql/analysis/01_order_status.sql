SELECT status, COUNT(*) AS transaction_rows, SUM(total_cents) AS order_value_cents
FROM sales
GROUP BY status
ORDER BY transaction_rows DESC, status;
