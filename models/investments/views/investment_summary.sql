{{ config(materialized='view') }}
SELECT user_id, SUM(value_cents) AS total_value_cents
FROM {{ source('acme_app', 'portfolio_snapshots') }}
GROUP BY 1
