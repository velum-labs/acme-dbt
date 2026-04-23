{{ config(materialized='view') }}
SELECT
  u.id AS user_id,
  u.full_name,
  ub.checking_balance_cents,
  ub.savings_balance_cents,
  ub.investment_balance_cents,
  ub.total_balance_cents,
  ub.total_balance_dollars,
  uts.total_credit_cents,
  uts.total_debit_cents,
  {{ cents_to_dollars('uts.total_credit_cents') }} AS total_credits_dollars,
  {{ cents_to_dollars('uts.total_debit_cents') }} AS total_debits_dollars
FROM {{ ref('users') }} u
LEFT JOIN {{ ref('user_balances') }} ub ON u.id = ub.user_id
LEFT JOIN {{ ref('user_transactions_summary') }} uts ON u.id = uts.user_id
