{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'ledger_entries') }}
