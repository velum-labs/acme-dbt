{{ config(materialized='table') }}

WITH all_transactions AS (
  SELECT id, account_id, amount_cents, currency, merchant_name AS counterparty, status, created_at, txn_type
  FROM {{ ref('card_transactions') }}
  UNION ALL
  SELECT id, account_id, amount_cents, currency, NULL AS counterparty, status, created_at, txn_type
  FROM {{ ref('ach_transfers') }}
  UNION ALL
  SELECT id, account_id, amount_cents, currency, beneficiary_name AS counterparty, status, created_at, txn_type
  FROM {{ ref('wire_transfers') }}
  UNION ALL
  SELECT id, account_id, amount_cents, currency, CAST(counterparty_account_id AS STRING) AS counterparty, status, created_at, txn_type
  FROM {{ ref('internal_transfers') }}
  UNION ALL
  SELECT id, account_id, amount_cents, currency, payee_name AS counterparty, status, created_at, txn_type
  FROM {{ ref('bill_payments') }}
  UNION ALL
  SELECT id, account_id, amount_cents, currency, NULL AS counterparty, status, created_at, txn_type
  FROM {{ ref('refunds') }}
  UNION ALL
  SELECT id, account_id, amount_cents, currency, NULL AS counterparty, status, created_at, txn_type
  FROM {{ ref('reversals') }}
  UNION ALL
  SELECT id, account_id, amount_cents, currency, source_type AS counterparty, status, created_at, txn_type
  FROM {{ ref('deposits') }}
  UNION ALL
  SELECT id, account_id, amount_cents, currency, destination_type AS counterparty, status, created_at, txn_type
  FROM {{ ref('withdrawals') }}
  UNION ALL
  SELECT id, account_id, amount_cents, currency, employer_name AS counterparty, status, created_at, txn_type
  FROM {{ ref('direct_deposits') }}
)
SELECT
  t.*,
  a.user_id,
  a.type AS account_type,
  u.full_name AS user_name,
  {{ cents_to_dollars('t.amount_cents') }} AS amount_dollars,
  CASE
    WHEN t.amount_cents > 1000000 THEN 'large'
    WHEN t.amount_cents > 100000 THEN 'medium'
    ELSE 'standard'
  END AS size_category,
  DATE(t.created_at) AS transaction_date
FROM all_transactions t
JOIN {{ source('acme_app', 'accounts') }} a ON t.account_id = a.id
JOIN {{ source('acme_app', 'users') }} u ON a.user_id = u.id
WHERE t.status = 'completed'
