{{config(
    materialized='view',
    schema='gold',
    alias='mart_supply_dynamics'
)}}


select 
    id as coin_id,
    coin_name,
    circulating_supply, 
    total_supply,
    max_supply,
    case when
        max_supply is not null then (circulating_supply / max_supply) * 100
        else null
    end as percentage_issued,


    case 
    when
        max_supply is null then 'Infinite Supply (Inflationary)'
        when (circulating_supply / nullif(max_supply, 0)) > 0.9 then 'Highly Scarce'
        else 'Early Distribution'
    end as scarcity_rating

from {{ref('stg_coins_markets')}}
    