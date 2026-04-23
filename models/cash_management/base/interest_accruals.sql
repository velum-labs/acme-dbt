{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'interest_accruals') }}
