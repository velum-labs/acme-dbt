{{ config(materialized='view') }}
SELECT event_type, DATE(created_at) AS date, COUNT(DISTINCT user_id) AS unique_users
FROM {{ ref('event_tracking') }}
GROUP BY 1, 2
