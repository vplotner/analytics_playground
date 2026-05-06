{{ config(
    materialized = 'table'
) }}

SELECT 
    greeting,
    CURRENT_TIMESTAMP() AS loaded_at
FROM {{ source('analytics_playground', 'hello_world') }}