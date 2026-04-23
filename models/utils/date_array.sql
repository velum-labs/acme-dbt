{{ config(materialized='ephemeral') }}
SELECT date FROM UNNEST(GENERATE_DATE_ARRAY('2020-01-01', CURRENT_DATE())) AS date
