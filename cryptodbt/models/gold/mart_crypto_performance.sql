{{config(
    materialized='view',
    schema='gold',
    alias='mart_crypto_performance'
)}}


with dim_coins as (
    select * from {{ ref('dim_coins') }}
),
fct_market_prices as (
    select * from {{ ref('fct_market_prices') }}
)

select
    d.coin_name,
    d.symbol,
    f.current_price,
    f.price_change_percentage_24h,

    case 
        when f.price_change_percentage_24h > 5 then 'Top Gainer'
        when f.price_change_percentage_24h < -5 then 'Top Loser'
        else 'Stable'
    end as market_sentiment,

    rank() over(order by f.market_cap desc) as market_cap_rank
    
    from dim_coins d
    join fct_market_prices f on d.coin_id = f.coin_id