{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  u.user_segment
FROM {{ ref('users') }} u
-- users_referral_stats: aggregated user-level metrics
