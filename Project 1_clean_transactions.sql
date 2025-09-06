-- 01_clean_transactions.sql
-- Create a cleaned, analysis-ready transactions table
-- Adjust types / syntax per your DB (Postgres, MySQL, SQL Server)

-- If using Postgres or compatible:
DROP TABLE IF EXISTS transactions_clean;
CREATE TABLE transactions_clean AS
SELECT
  CAST(order_id AS VARCHAR(100))        AS order_id,
  CAST(order_date AS DATE)              AS order_date,
  CAST(product_id AS VARCHAR(100))      AS product_id,
  COALESCE(CAST(qty AS INT),0)          AS qty,
  COALESCE(CAST(unit_price AS NUMERIC),0.0) AS unit_price,
  COALESCE(CAST(unit_cost AS NUMERIC),0.0)  AS unit_cost,
  COALESCE(region,'Unknown')            AS region,
  COALESCE(category,'Unknown')          AS category,
  COALESCE(sub_category,'Unknown')      AS sub_category
FROM transactions
WHERE order_date IS NOT NULL
  AND COALESCE(qty,0) > 0;

-- Add computed columns if not present
ALTER TABLE transactions_clean
  ADD COLUMN IF NOT EXISTS revenue NUMERIC,
  ADD COLUMN IF NOT EXISTS profit NUMERIC;

UPDATE transactions_clean
SET revenue = qty * unit_price,
    profit  = qty * (unit_price - unit_cost);

-- Basic QA checks (run separately)
-- SELECT COUNT(*) FROM transactions_clean;
-- SELECT MIN(order_date), MAX(order_date) FROM transactions_clean;
