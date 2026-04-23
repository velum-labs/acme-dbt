{{ config(materialized='view') }}
SELECT user_id, 'checking' AS product, 0.8 AS score FROM {{ ref('users') }}
