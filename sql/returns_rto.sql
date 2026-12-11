-- Returns / RTO rate by channel and payment type (sample schema)
SELECT channel, payment_type,
       COUNT(*) AS orders,
       SUM(CASE WHEN returned = 1 THEN 1 ELSE 0 END) AS returned_orders,
       ROUND(AVG(returned) * 100, 1) AS return_rate_pct
FROM orders
GROUP BY channel, payment_type
ORDER BY return_rate_pct DESC;
