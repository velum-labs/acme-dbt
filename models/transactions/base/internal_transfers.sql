{{ config(materialized='view') }}
SELECT
  t.id,
  t.account_id,
  t.amount_cents,
  t.currency,
  t.counterparty_account_id,
  t.status,
  t.created_at,
  'internal_transfer' AS txn_type
FROM {{ source('acme_app', 'internal_transfers') }} t
