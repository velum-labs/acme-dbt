{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  u.user_segment,
  uts.days_since_last_transaction,
  ub.total_balance_dollars,
  CASE
    WHEN uts.days_since_last_transaction > 60 AND ub.total_balance_dollars < 100 THEN 'high'
    WHEN uts.days_since_last_transaction > 30 THEN 'medium'
    ELSE 'low'
  END AS churn_risk,
  CASE
    WHEN uts.days_since_last_transaction > 90 THEN 'churned'
    WHEN uts.days_since_last_transaction > 60 THEN 'at_risk'
    WHEN uts.days_since_last_transaction > 30 THEN 'cooling'
    ELSE 'engaged'
  END AS engagement_status
FROM {{ ref('users') }} u
LEFT JOIN {{ ref('user_transactions_summary') }} uts ON u.id = uts.user_id
LEFT JOIN {{ ref('user_balances') }} ub ON u.id = ub.user_id
