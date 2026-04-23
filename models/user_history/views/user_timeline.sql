{{ config(materialized='view') }}
SELECT user_id, DATE(created_at) AS date, COUNT(*) AS events
FROM {{ ref('activity_daily') }}
GROUP BY 1, 2
