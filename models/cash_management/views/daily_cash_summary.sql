{{ config(materialized='view') }}
-- Aggregated daily_cash_summary view
SELECT DATE(created_at) AS date, COUNT(*) AS count, SUM(amount_cents) AS total_cents
FROM {{ ref('daily_account_balances') }}
GROUP BY 1
