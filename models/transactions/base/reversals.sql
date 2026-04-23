{{ config(materialized='view') }}
SELECT
  r.id,
  r.account_id,
  r.amount_cents,
  r.currency,
  r.original_transaction_id,
  r.reason,
  r.status,
  r.created_at,
  'reversal' AS txn_type
FROM {{ source('acme_app', 'reversals') }} r
