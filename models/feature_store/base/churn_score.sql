{{ config(materialized='table') }}
SELECT user_id, 0.5 AS score, CURRENT_TIMESTAMP() AS computed_at
FROM {{ ref('users') }}
