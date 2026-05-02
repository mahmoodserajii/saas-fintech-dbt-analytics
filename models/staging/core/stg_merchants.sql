SELECT
    merchant_id,
    NULLIF(signup_date, '')::date AS signup_date,
    NULLIF(churn_date, '')::date AS churn_date,
    segment,
    country,
    acquisition_channel
FROM {{ source('raw', 'dim_merchants') }}