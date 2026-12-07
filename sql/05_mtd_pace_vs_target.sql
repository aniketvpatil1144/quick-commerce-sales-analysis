-- Question: Are we on pace to hit the November target?
-- Running month-to-date GMV compared with target and with time elapsed
USE qcommerce;

WITH daily AS (
  SELECT o.order_date, SUM(o.units * p.price) AS gmv
  FROM orders o
  JOIN products p USING (sku_id)
  WHERE o.order_date >= '2026-11-01'
    AND o.order_date <  '2026-12-01'
  GROUP BY o.order_date
),
run AS (
  SELECT order_date, gmv,
         SUM(gmv) OVER (ORDER BY order_date) AS mtd_gmv
  FROM daily
)
SELECT r.order_date,
       r.gmv,
       r.mtd_gmv,
       ROUND(100 * r.mtd_gmv / t.target_gmv, 1)   AS pct_of_target,
       ROUND(100 * DAY(r.order_date) / 30, 1)     AS pct_of_month
FROM run r
CROSS JOIN (SELECT SUM(target_gmv) AS target_gmv
            FROM monthly_targets
            WHERE month = '2026-11') t
WHERE DAY(r.order_date) IN (7, 14, 21, 28, 30)
ORDER BY r.order_date;
