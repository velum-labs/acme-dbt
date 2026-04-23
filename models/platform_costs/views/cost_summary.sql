{{ config(materialized='view') }}
SELECT DATE_TRUNC(date, MONTH) AS month, SUM(cost_cents) AS total
FROM {{ ref('infra_costs') }}
GROUP BY 1
