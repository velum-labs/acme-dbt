{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'kyc_verifications') }}
