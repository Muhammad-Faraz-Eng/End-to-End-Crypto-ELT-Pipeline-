{{config(
    materialized='table',
    schema='gold',
    alias='fct_market_prices'
)}}

with silver_data as (
    select * from {{ ref('stg_coins_markets') }}
)

select 
    id as coin_id,
    current_price,
    market_cap,
    total_volume,
    price_change_percentage_24h,
    ingestion_time as price_timestamp
from silver_data