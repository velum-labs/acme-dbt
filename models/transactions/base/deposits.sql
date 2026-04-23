{{ config(materialized='view') }}
SELECT
  d.id,
  d.account_id,
  d.amount_cents,
  d.currency,
  d.source_type,
  d.status,
  d.received_at,
  d.created_at,
  'deposit' AS txn_type
FROM {{ source('acme_app', 'deposits') }} d
