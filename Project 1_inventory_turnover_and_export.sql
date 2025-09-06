-- 03_inventory_turnover_and_export.sql
-- Compute Avg Daily Sales (ADS) and Days of Inventory per product
-- Assumes an `inventory` table: product_id, on_hand_qty
-- Uses last 365 days of transactions to compute ADS. Adjust period if needed.

WITH sales_365 AS (
  SELECT
    product_id,
    SUM(qty) AS units_sold_365
  FROM transactions_clean
  WHERE order_date >= CURRENT_DATE - INTERVAL '365' DAY
  GROUP BY product_id
),

ads AS (
  SELECT
    product_id,
    units_sold_365,
    units_sold_365 / 365.0 AS avg_daily_sales
  FROM sales_365
)

SELECT
  i.product_id,
  COALESCE(i.on_hand_qty,0) AS on_hand_qty,
  COALESCE(a.avg_daily_sales,0) AS avg_daily_sales,
  CASE WHEN COALESCE(a.avg_daily_sales,0)=0 THEN NULL ELSE ROUND(COALESCE(i.on_hand_qty,0) / a.avg_daily_sales,2) END AS days_of_inventory
FROM inventory i
LEFT JOIN ads a USING (product_id)
ORDER BY days_of_inventory DESC NULLS LAST;

-- Export example (Postgres)
-- \copy (SELECT * FROM (above SELECT) AS t) TO 'C:/temp/inventory_days.csv' CSV HEADER;
