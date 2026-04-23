{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'reconciliation_entries') }}
