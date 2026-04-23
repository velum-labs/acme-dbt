{{ config(materialized='view') }}
SELECT
  t.id,
  t.account_id,
  t.amount_cents,
  t.currency,
  t.beneficiary_name,
  t.beneficiary_bank,
  t.swift_code,
  t.status,
  t.created_at,
  'wire_transfer' AS txn_type
FROM {{ source('acme_app', 'wire_transfers') }} t
