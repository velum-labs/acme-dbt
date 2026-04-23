{{ config(materialized='view') }}
SELECT
  dd.id,
  dd.account_id,
  dd.amount_cents,
  dd.currency,
  dd.employer_name,
  dd.status,
  dd.expected_date,
  dd.received_at,
  dd.created_at,
  'direct_deposit' AS txn_type
FROM {{ source('acme_app', 'direct_deposits') }} dd
