-- 02_profit_margin_by_category.sql
-- Aggregates profit & margins at category / sub_category (and product level optional)

WITH agg AS (
  SELECT
    category,
    sub_category,
    product_id,
    SUM(revenue)  AS revenue,
    SUM(profit)   AS gross_profit,
    SUM(qty)      AS total_units_sold,
    COUNT(DISTINCT order_id) AS orders_count
  FROM transactions_clean
  GROUP BY category, sub_category, product_id
)

-- Category/sub_category level
SELECT
  category,
  sub_category,
  SUM(revenue)  AS revenue,
  SUM(gross_profit) AS gross_profit,
  CASE WHEN SUM(revenue)=0 THEN 0 ELSE ROUND(100.0 * SUM(gross_profit)/SUM(revenue),2) END AS profit_margin_pct,
  SUM(total_units_sold) AS total_units_sold,
  SUM(orders_count) AS orders_count
FROM agg
GROUP BY category, sub_category
ORDER BY gross_profit DESC;

-- Optional: product level export
-- SELECT * FROM agg ORDER BY gross_profit DESC;
