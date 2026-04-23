{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'fee_assessments') }}
