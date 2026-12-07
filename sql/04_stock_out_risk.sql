-- Question: Which products will run out before a 7-day supplier lead time?
-- Days of cover = stock on hand / daily run rate (DRR) over the last 30 days (November)
USE qcommerce;

WITH drr AS (
  SELECT sku_id, SUM(units) / 30 AS drr
  FROM orders
  WHERE order_date >= '2026-11-01'
    AND order_date <  '2026-12-01'
  GROUP BY sku_id
),
po AS (
  SELECT sku_id, SUM(qty) AS open_po
  FROM purchase_orders
  WHERE status = 'OPEN'
  GROUP BY sku_id
)
SELECT p.product_name,
       i.stock_on_hand,
       ROUND(d.drr)                        AS drr,
       ROUND(i.stock_on_hand / d.drr, 1)   AS days_of_cover,
       COALESCE(po.open_po, 0)             AS open_po,
       CASE WHEN i.stock_on_hand / d.drr < 7  THEN 'Stock-out risk'
            WHEN i.stock_on_hand / d.drr < 12 THEN 'Reorder soon'
            ELSE 'Healthy' END             AS status
FROM inventory i
JOIN products p  USING (sku_id)
JOIN drr d       USING (sku_id)
LEFT JOIN po     USING (sku_id)
WHERE i.snapshot_date = '2026-11-30'
ORDER BY days_of_cover;
