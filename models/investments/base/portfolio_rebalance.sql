{{ config(materialized='view') }}
SELECT * FROM {{ source('acme_app', 'investment_orders') }}
WHERE order_type = 'portfolio_rebalance'
