{{ config(materialized='view') }}
-- referral_info: derived from acme_app source tables
SELECT
  u.id AS user_id,
  u.created_at
FROM {{ source('acme_app', 'users') }} u
-- TODO: join with referral_info-specific source tables
