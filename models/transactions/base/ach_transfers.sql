{{ config(materialized='view') }}
SELECT
  t.id,
  t.account_id,
  t.amount_cents,
  t.currency,
  t.direction,
  t.routing_number,
  t.status,
  t.initiated_at,
  t.settled_at,
  t.created_at,
  'ach_transfer' AS txn_type
FROM {{ source('acme_app', 'ach_transfers') }} t
