{{ config(materialized='view') }}
SELECT
  pm.user_id,
  COUNT(*) AS total_payment_methods,
  COUNTIF(pm.type = 'bank_account') AS linked_bank_accounts,
  COUNTIF(pm.type = 'debit_card') AS linked_debit_cards,
  COUNTIF(pm.type = 'credit_card') AS linked_credit_cards,
  COUNTIF(pm.status = 'active') AS active_payment_methods
FROM {{ source('acme_app', 'payment_methods') }} pm
GROUP BY 1
