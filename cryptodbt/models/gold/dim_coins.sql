{{config(
    materialized='table',
    schema='gold',
    alias='dim_coins'
)}}

with silver_data as (
    select * from {{ ref('stg_coins_markets') }}
)

select 
    distinct 
        id as coin_id,
        coin_name,
        symbol,
        image
    from silver_data