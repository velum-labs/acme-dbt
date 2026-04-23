{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  u.full_name,
  u.email,
  u.phone,
  u.date_of_birth,
  u.country_code,
  c.street_address,
  c.city,
  c.state,
  c.zip_code,
  c.country AS address_country
FROM {{ source('acme_app', 'users') }} u
LEFT JOIN {{ source('acme_app', 'user_addresses') }} c
  ON u.id = c.user_id AND c.is_primary = TRUE
