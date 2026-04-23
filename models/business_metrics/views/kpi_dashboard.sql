{{ config(materialized='view') }}
SELECT DATE_TRUNC(date, WEEK) AS week, SUM(count) AS total
FROM {{ ref('daily_revenue') }}
GROUP BY 1
