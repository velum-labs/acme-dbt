{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  u.created_at AS registered_at,
  DATE_DIFF(CURRENT_DATE(), DATE(u.created_at), DAY) AS days_since_registration,
  o.step_name AS last_onboarding_step,
  o.completed_at AS onboarding_completed_at,
  CASE WHEN o.step_name = 'complete' THEN TRUE ELSE FALSE END AS onboarding_complete,
  r.code AS referral_code_used,
  attr.utm_source,
  attr.utm_medium,
  attr.utm_campaign
FROM {{ source('acme_app', 'users') }} u
LEFT JOIN (
  SELECT user_id, step_name, completed_at,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY step_order DESC) AS rn
  FROM {{ source('acme_app', 'onboarding_steps') }}
) o ON u.id = o.user_id AND o.rn = 1
LEFT JOIN {{ source('acme_app', 'referral_completions') }} r ON u.id = r.referred_user_id
LEFT JOIN (
  SELECT user_id, utm_source, utm_medium, utm_campaign,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY created_at) AS rn
  FROM {{ source('acme_app', 'attribution_events') }}
) attr ON u.id = attr.user_id AND attr.rn = 1
