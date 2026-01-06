{{config(
    materialized='view',
    schema='gold',
    alias='mart_market_intelligence'
)}}

with market_stats as (
    select *,
    sum(market_cap) over () as total_market_cap,
    avg(market_cap) over () as avg_market_cap
    from 
    {{ref('fct_market_prices')}}
)

select 
    f.coin_id,
    f.current_price,

    (f.market_cap / nullif(m.total_market_cap, 0)) * 100 as market_dominance_pct,
    ((s.high_24h - s.low_24h) / nullif(f.current_price, 0)) * 100 as intra_day_volatility_pct,

    case 
        when f.current_price > m.avg_market_cap then 'Premium' 
        else 'Discount'
    end as price_tier,

    f.total_volume / nullif(f.market_cap, 0) as liquidity_ratio

from market_stats m
join {{ ref ('fct_market_prices')}} f on m.coin_id = f.coin_id
join {{ ref('dim_coins')}} d on m.coin_id = d.coin_id
join {{ ref('stg_coins_markets')}} s on m.coin_id = s.id
