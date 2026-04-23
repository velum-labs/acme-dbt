{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'exchange_rates') }}
