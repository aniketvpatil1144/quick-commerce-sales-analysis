-- Question: Which app is growing fastest month on month?
USE qcommerce;

WITH monthly AS (
  SELECT DATE_FORMAT(o.order_date, '%Y-%m') AS month,
         o.platform,
         SUM(o.units * p.price)            AS gmv
  FROM orders o
  JOIN products p ON p.sku_id = o.sku_id
  WHERE o.order_date >= '2026-09-01'
    AND o.order_date <  '2026-12-01'
  GROUP BY month, o.platform
)
SELECT month,
       platform,
       gmv,
       ROUND(100 * (gmv - LAG(gmv) OVER (PARTITION BY platform ORDER BY month))
                 / LAG(gmv) OVER (PARTITION BY platform ORDER BY month), 1) AS mom_growth_pct
FROM monthly
ORDER BY platform, month;
