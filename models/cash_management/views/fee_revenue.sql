{{ config(materialized='view') }}
-- Aggregated fee_revenue view
SELECT DATE(created_at) AS date, COUNT(*) AS count, SUM(amount_cents) AS total_cents
FROM {{ ref('fee_assessments') }}
GROUP BY 1
