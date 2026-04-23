{{ config(materialized='view') }}
SELECT DATE(created_at) AS date, status, COUNT(*) AS count
FROM {{ source('acme_app', 'kyc_verifications') }}
GROUP BY 1, 2
