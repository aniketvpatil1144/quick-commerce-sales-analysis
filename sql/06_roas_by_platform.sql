-- Question: Which platform returns the most GMV for every rupee of ad spend?
USE qcommerce;

WITH gmv AS (
  SELECT o.platform, SUM(o.units * p.price) AS gmv
  FROM orders o
  JOIN products p ON p.sku_id = o.sku_id
  WHERE o.order_date >= '2026-11-01' AND o.order_date < '2026-12-01'
  GROUP BY o.platform
),
ads AS (
  SELECT platform, SUM(ad_spend) AS ad_spend
  FROM ad_spend
  WHERE spend_date >= '2026-11-01' AND spend_date < '2026-12-01'
  GROUP BY platform
)
SELECT g.platform,
       ROUND(g.gmv)                  AS gmv,
       ROUND(a.ad_spend)             AS ad_spend,
       ROUND(g.gmv / a.ad_spend, 2)  AS roas
FROM gmv g
JOIN ads a ON a.platform = g.platform
ORDER BY roas DESC;
