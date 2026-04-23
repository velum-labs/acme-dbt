{{ config(materialized='table') }}

WITH latest_kyc AS (
  SELECT user_id, status, risk_score, document_type,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY verified_at DESC) AS ranking
  FROM {{ source('acme_app', 'kyc_verifications') }}
  QUALIFY ranking = 1
),
latest_login AS (
  SELECT user_id, ip_address, created_at AS last_login_at,
    ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY created_at DESC) AS ranking
  FROM {{ source('acme_app', 'audit_login_events') }}
  QUALIFY ranking = 1
),
account_counts AS (
  SELECT user_id, COUNT(*) AS account_count
  FROM {{ source('acme_app', 'accounts') }}
  WHERE status = 'open'
  GROUP BY 1
)
SELECT
  u.id,
  u.email,
  u.phone,
  u.full_name,
  u.date_of_birth,
  u.ssn_hash,
  u.country_code,
  u.status,
  u.created_at,
  u.updated_at,
  latest_kyc.status AS kyc_status,
  latest_kyc.risk_score AS kyc_risk_score,
  latest_login.last_login_at,
  COALESCE(account_counts.account_count, 0) AS open_account_count,
  CASE
    WHEN latest_kyc.status = 'approved' AND account_counts.account_count > 0 THEN 'active'
    WHEN latest_kyc.status = 'pending' THEN 'onboarding'
    WHEN latest_kyc.status = 'rejected' THEN 'blocked'
    WHEN latest_login.last_login_at < TIMESTAMP_SUB(CURRENT_TIMESTAMP(), INTERVAL 90 DAY) THEN 'dormant'
    ELSE 'inactive'
  END AS user_segment
FROM {{ source('acme_app', 'users') }} u
LEFT JOIN latest_kyc ON u.id = latest_kyc.user_id
LEFT JOIN latest_login ON u.id = latest_login.user_id
LEFT JOIN account_counts ON u.id = account_counts.user_id
