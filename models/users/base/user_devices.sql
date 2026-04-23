{{ config(materialized='view') }}
-- user_devices: derived from acme_app source tables
SELECT
  u.id AS user_id,
  u.created_at
FROM {{ source('acme_app', 'users') }} u
-- TODO: join with user_devices-specific source tables
