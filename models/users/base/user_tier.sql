{{ config(materialized='view') }}
SELECT
  ta.user_id,
  td.name AS tier_name,
  td.level AS tier_level,
  ta.assigned_at,
  ta.expires_at,
  rp.balance AS reward_points_balance
FROM {{ source('acme_app', 'tier_assignments') }} ta
JOIN {{ source('acme_app', 'tier_definitions') }} td ON ta.tier_id = td.id
LEFT JOIN (
  SELECT user_id, SUM(CASE WHEN type = 'earn' THEN points ELSE -points END) AS balance
  FROM {{ source('acme_app', 'reward_points') }}
  GROUP BY 1
) rp ON ta.user_id = rp.user_id
WHERE ta.is_current = TRUE
