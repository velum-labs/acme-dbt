{{ config(materialized='view') }}
-- user_ab_tests: derived from acme_app source tables
SELECT
  u.id AS user_id,
  u.created_at
FROM {{ source('acme_app', 'users') }} u
-- TODO: join with user_ab_tests-specific source tables
