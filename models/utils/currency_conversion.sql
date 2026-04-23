{{ config(materialized='view') }}
SELECT from_currency, to_currency, rate, effective_date
FROM {{ source('acme_app', 'fx_rates') }}
