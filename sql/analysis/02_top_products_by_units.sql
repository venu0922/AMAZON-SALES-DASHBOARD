SELECT product, SUM(quantity) AS units_sold
FROM delivered
GROUP BY product
ORDER BY units_sold DESC, product
LIMIT 10;
