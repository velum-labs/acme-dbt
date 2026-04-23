{{ config(materialized='view') }}
SELECT
  u.*,
  bi.street_address,
  bi.city,
  bi.state,
  bi.zip_code,
  ci.kyc_status,
  ci.kyc_risk_score,
  ci.kyc_expired,
  ri.registered_at,
  ri.days_since_registration,
  ri.onboarding_complete,
  ri.referral_code_used,
  ri.utm_source,
  ua.total_accounts,
  ua.open_accounts,
  ub.total_balance_dollars,
  uts.total_transactions,
  uts.days_since_last_transaction,
  upm.active_payment_methods,
  urp.risk_tier,
  ut.tier_name
FROM {{ ref('users') }} u
LEFT JOIN {{ ref('basic_info') }} bi ON u.id = bi.user_id
LEFT JOIN {{ ref('compliance_info') }} ci ON u.id = ci.user_id
LEFT JOIN {{ ref('registration_info') }} ri ON u.id = ri.user_id
LEFT JOIN {{ ref('user_accounts') }} ua ON u.id = ua.user_id
LEFT JOIN {{ ref('user_balances') }} ub ON u.id = ub.user_id
LEFT JOIN {{ ref('user_transactions_summary') }} uts ON u.id = uts.user_id
LEFT JOIN {{ ref('user_payment_methods') }} upm ON u.id = upm.user_id
LEFT JOIN {{ ref('user_risk_profile') }} urp ON u.id = urp.user_id
LEFT JOIN {{ ref('user_tier') }} ut ON u.id = ut.user_id
