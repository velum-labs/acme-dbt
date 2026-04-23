{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'system_settings') }}
