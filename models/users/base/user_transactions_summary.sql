{{ config(materialized='view') }}
SELECT
  a.user_id,
  COUNT(t.id) AS total_transactions,
  COUNTIF(t.type = 'credit') AS total_credits,
  COUNTIF(t.type = 'debit') AS total_debits,
  SUM(CASE WHEN t.type = 'credit' THEN t.amount_cents ELSE 0 END) AS total_credit_cents,
  SUM(CASE WHEN t.type = 'debit' THEN t.amount_cents ELSE 0 END) AS total_debit_cents,
  MIN(t.created_at) AS first_transaction_at,
  MAX(t.created_at) AS last_transaction_at,
  DATE_DIFF(CURRENT_DATE(), DATE(MAX(t.created_at)), DAY) AS days_since_last_transaction
FROM {{ source('acme_app', 'accounts') }} a
JOIN {{ source('acme_app', 'transactions') }} t ON a.id = t.account_id
WHERE t.status = 'completed'
GROUP BY 1
