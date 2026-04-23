{{ config(materialized='view') }}
-- notification_preferences: derived from acme_app source tables
SELECT
  u.id AS user_id,
  u.created_at
FROM {{ source('acme_app', 'users') }} u
-- TODO: join with notification_preferences-specific source tables
