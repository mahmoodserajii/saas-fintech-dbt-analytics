SELECT 
    m.merchant_id,
    m.segment,
    m.signup_date,
    m.acquisition_channel,
    SUM(ms.marketing_spend)::numeric AS total_cac
FROM {{ ref('stg_merchants') }} m
LEFT JOIN {{ ref('stg_marketing_spend') }} ms
    USING (merchant_id)
GROUP BY 1,2,3,4