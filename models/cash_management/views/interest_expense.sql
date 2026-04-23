{{ config(materialized='view') }}
-- Aggregated interest_expense view
SELECT DATE(created_at) AS date, COUNT(*) AS count, SUM(amount_cents) AS total_cents
FROM {{ ref('interest_accruals') }}
GROUP BY 1
