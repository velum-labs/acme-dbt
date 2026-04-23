{{ config(materialized='incremental', unique_key='id') }}
SELECT * FROM {{ source('acme_app', 'app_events') }}
{% if is_incremental() %} WHERE created_at > (SELECT MAX(created_at) FROM {{ this }}) {% endif %}
