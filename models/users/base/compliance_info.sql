{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  k.status AS kyc_status,
  k.document_type,
  k.risk_score,
  k.verified_at AS kyc_verified_at,
  k.expires_at AS kyc_expires_at,
  CASE WHEN k.expires_at < CURRENT_TIMESTAMP() THEN TRUE ELSE FALSE END AS kyc_expired,
  a.id AS latest_aml_alert_id,
  a.rule_code AS latest_aml_rule,
  a.severity AS latest_aml_severity,
  a.status AS latest_aml_status
FROM {{ source('acme_app', 'users') }} u
LEFT JOIN (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY created_at DESC) AS rn
  FROM {{ source('acme_app', 'kyc_verifications') }}
) k ON u.id = k.user_id AND k.rn = 1
LEFT JOIN (
  SELECT *, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY created_at DESC) AS rn
  FROM {{ source('acme_app', 'aml_alerts') }}
) a ON u.id = a.user_id AND a.rn = 1
