{{ config(materialized='view') }}
SELECT * FROM {{ ref('product_scores') }}
