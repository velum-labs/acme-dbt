SELECT id, amount_cents
FROM {{ ref('transactions_full') }}
WHERE amount_cents < 0
  AND txn_type NOT IN ('refund', 'reversal')
