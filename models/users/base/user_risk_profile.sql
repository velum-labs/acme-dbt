{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  k.risk_score AS kyc_risk_score,
  rs.score AS behavioral_risk_score,
  cs.score AS credit_score,
  COUNTIF(al.severity = 'critical') AS critical_aml_alerts,
  COUNTIF(al.severity = 'high') AS high_aml_alerts,
  COUNTIF(fa.id IS NOT NULL) AS fraud_alerts_count,
  CASE
    WHEN k.risk_score > 0.8 OR COUNTIF(al.severity = 'critical') > 0 THEN 'high'
    WHEN k.risk_score > 0.5 OR COUNTIF(al.severity = 'high') > 0 THEN 'medium'
    ELSE 'low'
  END AS risk_tier
FROM {{ source('acme_app', 'users') }} u
LEFT JOIN (SELECT *, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY created_at DESC) AS rn FROM {{ source('acme_app', 'kyc_verifications') }}) k ON u.id = k.user_id AND k.rn = 1
LEFT JOIN (SELECT *, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY created_at DESC) AS rn FROM {{ source('acme_app', 'risk_scores') }}) rs ON u.id = rs.user_id AND rs.rn = 1
LEFT JOIN (SELECT *, ROW_NUMBER() OVER (PARTITION BY user_id ORDER BY created_at DESC) AS rn FROM {{ source('acme_app', 'credit_scores') }}) cs ON u.id = cs.user_id AND cs.rn = 1
LEFT JOIN {{ source('acme_app', 'aml_alerts') }} al ON u.id = al.user_id AND al.status = 'open'
LEFT JOIN {{ source('acme_app', 'fraud_alerts') }} fa ON u.id = fa.user_id AND fa.status = 'open'
GROUP BY 1, 2, 3, 4
