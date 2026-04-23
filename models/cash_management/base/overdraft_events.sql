{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'overdraft_events') }}
