{{ config(materialized='view') }}
SELECT
  DATE(u.created_at) AS registration_date,
  COUNT(*) AS registrations,
  COUNTIF(ri.onboarding_complete) AS completed_onboarding,
  COUNTIF(ua.total_accounts > 0) AS opened_account,
  COUNTIF(uts.total_transactions > 0) AS made_first_transaction,
  COUNTIF(upm.active_payment_methods > 0) AS linked_payment_method,
  SAFE_DIVIDE(COUNTIF(ri.onboarding_complete), COUNT(*)) AS onboarding_rate,
  SAFE_DIVIDE(COUNTIF(uts.total_transactions > 0), COUNT(*)) AS activation_rate
FROM {{ source('acme_app', 'users') }} u
LEFT JOIN {{ ref('registration_info') }} ri ON u.id = ri.user_id
LEFT JOIN {{ ref('user_accounts') }} ua ON u.id = ua.user_id
LEFT JOIN {{ ref('user_transactions_summary') }} uts ON u.id = uts.user_id
LEFT JOIN {{ ref('user_payment_methods') }} upm ON u.id = upm.user_id
GROUP BY 1
