{{ config(materialized='view') }}
SELECT
  a.user_id,
  SUM(CASE WHEN a.type = 'checking' THEN db.balance_cents ELSE 0 END) AS checking_balance_cents,
  SUM(CASE WHEN a.type = 'savings' THEN db.balance_cents ELSE 0 END) AS savings_balance_cents,
  SUM(CASE WHEN a.type = 'investment' THEN db.balance_cents ELSE 0 END) AS investment_balance_cents,
  SUM(db.balance_cents) AS total_balance_cents,
  {{ cents_to_dollars('SUM(db.balance_cents)') }} AS total_balance_dollars
FROM {{ source('acme_app', 'accounts') }} a
LEFT JOIN (
  SELECT account_id, balance_cents,
    ROW_NUMBER() OVER (PARTITION BY account_id ORDER BY date DESC) AS rn
  FROM {{ source('acme_app', 'daily_balances') }}
) db ON a.id = db.account_id AND db.rn = 1
WHERE a.status = 'open'
GROUP BY 1
