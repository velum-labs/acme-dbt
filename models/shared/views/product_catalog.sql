{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'product_catalog') }}
