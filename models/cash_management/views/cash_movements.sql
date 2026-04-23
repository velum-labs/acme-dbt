{{ config(materialized='view') }}
-- Aggregated cash_movements view
SELECT DATE(created_at) AS date, COUNT(*) AS count, SUM(amount_cents) AS total_cents
FROM {{ ref('deposits') }}
GROUP BY 1
