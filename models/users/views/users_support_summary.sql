{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  u.user_segment
FROM {{ ref('users') }} u
-- users_support_summary: aggregated user-level metrics
