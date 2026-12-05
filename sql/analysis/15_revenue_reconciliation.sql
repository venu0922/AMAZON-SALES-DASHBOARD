SELECT SUM(total_cents) AS delivered_order_value_cents,
       SUM(tax_cents) AS tax_cents, SUM(shipping_cents) AS shipping_cents,
       SUM(revenue_cents) AS merchandise_revenue_cents
FROM delivered;
