{{ config(materialized='view') }}
-- session_activity: derived from acme_app source tables
SELECT
  u.id AS user_id,
  u.created_at
FROM {{ source('acme_app', 'users') }} u
-- TODO: join with session_activity-specific source tables
