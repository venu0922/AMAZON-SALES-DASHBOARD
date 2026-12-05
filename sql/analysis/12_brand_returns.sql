SELECT brand, COUNT(*) AS transaction_rows,
       SUM(CASE WHEN status = 'Returned' THEN 1 ELSE 0 END) AS returned_rows,
       ROUND(100.0 * SUM(CASE WHEN status = 'Returned' THEN 1 ELSE 0 END)
             / COUNT(*), 2) AS returned_row_pct
FROM sales
GROUP BY brand
ORDER BY returned_row_pct DESC, brand;
