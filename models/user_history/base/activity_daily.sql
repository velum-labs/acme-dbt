{{ config(materialized='incremental', unique_key='id') }}
SELECT id, user_id, created_at FROM {{ source('acme_app', 'audit_events') }}
{% if is_incremental() %} WHERE created_at > (SELECT MAX(created_at) FROM {{ this }}) {% endif %}
