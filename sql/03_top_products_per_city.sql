-- Question: What are the 2 best-selling products in each city in November?
USE qcommerce;

WITH city_sku AS (
  SELECT o.city,
         p.product_name,
         SUM(o.units)           AS units,
         SUM(o.units * p.price) AS gmv
  FROM orders o
  JOIN products p ON p.sku_id = o.sku_id
  WHERE o.order_date >= '2026-11-01'
    AND o.order_date <  '2026-12-01'
  GROUP BY o.city, p.product_name
),
ranked AS (
  SELECT *,
         ROW_NUMBER() OVER (PARTITION BY city ORDER BY gmv DESC) AS rn
  FROM city_sku
)
SELECT city, rn AS rank_in_city, product_name, units, gmv
FROM ranked
WHERE rn <= 2
ORDER BY city, rn;
