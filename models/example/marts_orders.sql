{{ config(
    materialized = 'table'
) }}

WITH orders AS (
    SELECT * FROM {{ source('thelook_ecommerce', 'orders') }}
),

users AS (
    SELECT * FROM {{ source('thelook_ecommerce', 'users') }}
)

SELECT 
    o.order_id,
    o.user_id,
    u.first_name,
    u.last_name,
    u.email,
    o.status,
    o.created_at,
    CURRENT_TIMESTAMP() AS loaded_at
FROM orders o
LEFT JOIN users u 
    ON o.user_id = u.id
WHERE o.created_at >= '2024-01-01'
LIMIT 10000