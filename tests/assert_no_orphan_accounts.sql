SELECT a.id
FROM {{ source('acme_app', 'accounts') }} a
LEFT JOIN {{ source('acme_app', 'users') }} u ON a.user_id = u.id
WHERE u.id IS NULL
