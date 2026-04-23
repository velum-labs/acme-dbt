{{ config(materialized='view') }}
SELECT
  bp.id,
  bp.account_id,
  bp.amount_cents,
  bp.currency,
  bp.payee_name,
  bp.payee_account,
  bp.status,
  bp.scheduled_date,
  bp.paid_at,
  bp.created_at,
  'bill_payment' AS txn_type
FROM {{ source('acme_app', 'bill_payments') }} bp
