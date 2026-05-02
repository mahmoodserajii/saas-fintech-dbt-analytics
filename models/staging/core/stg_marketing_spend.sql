SELECT
    merchant_id,
    channel,
    marketing_spend::numeric,
    event_date::date
FROM {{ source('raw', 'fact_marketing_spend') }}    