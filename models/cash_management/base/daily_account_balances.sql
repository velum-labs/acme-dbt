{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'daily_account_balances') }}
