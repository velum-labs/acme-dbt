{{ config(materialized='view') }}
SELECT
  a.user_id,
  COUNT(*) AS total_accounts,
  COUNTIF(a.status = 'open') AS open_accounts,
  COUNTIF(a.type = 'checking') AS checking_accounts,
  COUNTIF(a.type = 'savings') AS savings_accounts,
  COUNTIF(a.type = 'investment') AS investment_accounts,
  MIN(a.opened_at) AS first_account_opened,
  MAX(a.opened_at) AS last_account_opened
FROM {{ source('acme_app', 'accounts') }} a
GROUP BY 1
