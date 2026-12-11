-- Channel-wise revenue, units and AOV (sample schema, no company data)
SELECT
    channel,
    COUNT(DISTINCT order_id) AS orders,
    SUM(units) AS units_sold,
    SUM(revenue) AS net_revenue,
    ROUND(SUM(revenue) * 1.0 / NULLIF(SUM(units), 0), 2) AS revenue_per_unit
FROM sales
WHERE order_date >= CURRENT_DATE - INTERVAL '30 days'
GROUP BY channel
ORDER BY net_revenue DESC;
