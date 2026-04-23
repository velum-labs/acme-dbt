{{ config(materialized='view') }}
-- support_history: derived from acme_app source tables
SELECT
  u.id AS user_id,
  u.created_at
FROM {{ source('acme_app', 'users') }} u
-- TODO: join with support_history-specific source tables
