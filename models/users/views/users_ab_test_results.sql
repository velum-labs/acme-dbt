{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  u.user_segment
FROM {{ ref('users') }} u
-- users_ab_test_results: aggregated user-level metrics
