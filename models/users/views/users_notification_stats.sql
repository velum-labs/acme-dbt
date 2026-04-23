{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  u.user_segment
FROM {{ ref('users') }} u
-- users_notification_stats: aggregated user-level metrics
