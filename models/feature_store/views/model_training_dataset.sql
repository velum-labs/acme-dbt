{{ config(materialized='view') }}
SELECT * FROM {{ ref('churn_score') }}
