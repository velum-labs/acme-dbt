{{ config(materialized='view') }}
SELECT
  w.id,
  w.account_id,
  w.amount_cents,
  w.currency,
  w.destination_type,
  w.status,
  w.processed_at,
  w.created_at,
  'withdrawal' AS txn_type
FROM {{ source('acme_app', 'withdrawals') }} w
