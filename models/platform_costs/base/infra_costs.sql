{{ config(materialized='view') }}
SELECT service, cost_cents, date FROM {{ source('acme_app', 'api_requests') }}
