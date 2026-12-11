-- Top 20 SKUs by revenue with sell-through (sample schema)
WITH sku_sales AS (
    SELECT sku, SUM(units) AS units_sold, SUM(revenue) AS revenue
    FROM sales GROUP BY sku
)
SELECT s.sku, s.units_sold, s.revenue, i.stock,
       ROUND(s.units_sold * 100.0 / NULLIF(s.units_sold + i.stock, 0), 1) AS sell_through_pct
FROM sku_sales s
JOIN inventory i ON i.sku = s.sku
ORDER BY s.revenue DESC
LIMIT 20;
