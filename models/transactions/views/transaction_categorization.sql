{{ config(materialized='view') }}
SELECT
  t.*,
  CASE
    WHEN t.txn_type = 'card_purchase' AND ct.merchant_category_code IN ('5411', '5412', '5422', '5441', '5451', '5462') THEN 'groceries'
    WHEN t.txn_type = 'card_purchase' AND ct.merchant_category_code IN ('5812', '5813', '5814') THEN 'dining'
    WHEN t.txn_type = 'card_purchase' AND ct.merchant_category_code IN ('5541', '5542', '5983') THEN 'gas'
    WHEN t.txn_type = 'card_purchase' AND ct.merchant_category_code IN ('4121', '4131') THEN 'transport'
    WHEN t.txn_type = 'card_purchase' AND ct.merchant_category_code IN ('5912', '5122') THEN 'health'
    WHEN t.txn_type IN ('ach_transfer', 'wire_transfer') THEN 'transfer'
    WHEN t.txn_type = 'bill_payment' THEN 'bills'
    WHEN t.txn_type IN ('deposit', 'direct_deposit') THEN 'income'
    WHEN t.txn_type = 'refund' THEN 'refund'
    ELSE 'other'
  END AS spending_category
FROM {{ ref('transactions_full') }} t
LEFT JOIN {{ source('acme_app', 'card_transactions') }} ct ON t.id = ct.id AND t.txn_type = 'card_purchase'
