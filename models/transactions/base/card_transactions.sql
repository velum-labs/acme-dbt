{{ config(materialized='view') }}
SELECT
  ct.id,
  ct.account_id,
  ct.amount_cents,
  ct.currency,
  ct.merchant_name,
  ct.merchant_category_code,
  ct.status,
  ct.authorized_at,
  ct.settled_at,
  ct.created_at,
  'card_purchase' AS txn_type
FROM {{ source('acme_app', 'card_transactions') }} ct
WHERE ct.status != 'declined'
