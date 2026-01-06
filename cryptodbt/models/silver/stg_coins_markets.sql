{{config(
    materialized='table',
    schema='silver',
    alias='stg_coins_markets'
)}}

with coin_market_flatten as (
    select distinct
        ingestion_id as coin_id,
        coin_id as coin_name,
        {{ flatten_json('new_payload', [
            'symbol',
            'image',
            "current_price",
            'market_cap',
            "market_cap_rank",
            "fully_diluted_valuation",
            'total_volume',
            "high_24h",
            "low_24h",
            "price_change_24h",
            "price_change_percentage_24h",
            "market_cap_change_24h",
            "market_cap_change_percentage_24h",
            "circulating_supply",
            "total_supply",
            "max_supply",
            "ath",
            "ath_change_percentage",
            "ath_date",
            "atl",
            "atl_change_percentage",
            "atl_date",
            "last_updated"])            
            }},
            JSON_VALUE(new_payload, '$.roi.times') as roi_times,
            JSON_VALUE(new_payload, '$.roi.currency') as roi_currency,
            JSON_VALUE(new_payload, '$.roi.percentage') as roi_percentage,

            vs_currency,
            ingestion_time
    from {{ source('raw_data_source', 'coins_markets_raw') }}
),
typecasting_silver as (
    select distinct
        CAST(coin_id AS VARCHAR(100)) as id,
        CAST(coin_name AS VARCHAR(100)) as coin_name,
        CAST(symbol AS VARCHAR(50)) as symbol,
        CAST(image AS VARCHAR(MAX)) as image,
        
        -- Use TRY_CAST to prevent crashes on non-numeric strings
        TRY_CAST(current_price AS DECIMAL(38,8)) as current_price,
        TRY_CAST(market_cap AS DECIMAL(38,2)) as market_cap,
        TRY_CAST(market_cap_rank AS INT) as market_cap_rank,
        TRY_CAST(fully_diluted_valuation AS DECIMAL(38,2)) as fully_diluted_valuation,
        TRY_CAST(total_volume AS DECIMAL(38,2)) as total_volume,
        TRY_CAST(high_24h AS DECIMAL(38,8)) as high_24h,
        TRY_CAST(low_24h AS DECIMAL(38,8)) as low_24h,
        TRY_CAST(price_change_24h AS DECIMAL(38,8)) as price_change_24h,
        TRY_CAST(price_change_percentage_24h AS DECIMAL(38,5)) as price_change_percentage_24h,
        TRY_CAST(market_cap_change_24h AS DECIMAL(38,2)) as market_cap_change_24h,
        TRY_CAST(market_cap_change_percentage_24h AS DECIMAL(38,5)) as market_cap_change_percentage_24h,
        TRY_CAST(circulating_supply AS DECIMAL(38,8)) as circulating_supply,
        TRY_CAST(total_supply AS DECIMAL(38,8)) as total_supply,
        TRY_CAST(max_supply AS DECIMAL(38,8)) as max_supply,
        TRY_CAST(ath AS DECIMAL(38,8)) as ath,
        TRY_CAST(ath_change_percentage AS DECIMAL(38,5)) as ath_change_percentage,
        
        CAST(ath_date AS DATETIME2) as ath_date,
        TRY_CAST(atl AS DECIMAL(38,8)) as atl,
        TRY_CAST(atl_change_percentage AS DECIMAL(38,5)) as atl_change_percentage,
        CAST(atl_date AS DATETIME2) as atl_date,
        CAST(last_updated AS DATETIME2) as last_updated,
        
        TRY_CAST(roi_times AS DECIMAL(38,8)) as roi_times,
        CAST(roi_currency AS VARCHAR(50)) as roi_currency,
        TRY_CAST(roi_percentage AS DECIMAL(38,8)) as roi_percentage,
        
        CAST(vs_currency AS VARCHAR(20)) as vs_currency,
        CAST(ingestion_time AS DATETIME2) as ingestion_time
    from coin_market_flatten
    where current_price is not null and coin_id is not null
)
select * from typecasting_silver