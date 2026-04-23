{{ config(materialized='table') }}
SELECT DATE(created_at) AS date, COUNT(*) AS count
FROM {{ source('acme_app', 'transactions') }}
GROUP BY 1
