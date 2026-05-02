SELECT
    merchant_id,

    NULLIF(start_date, '')::date AS start_date,

    NULLIF(end_date, '')::date AS end_date,

    price
FROM {{ source('raw', 'fact_subscriptions') }}