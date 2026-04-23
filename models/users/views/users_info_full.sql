{{ config(materialized='table') }}
-- Materialized for performance: full denormalized user profile
SELECT * FROM {{ ref('users_info') }}
