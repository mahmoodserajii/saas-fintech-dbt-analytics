SELECT
    s.channel,
    s.spend_month,
    s.total_spend,
    COALESCE(r.revenue_generated, 0) AS total_revenue,

    ROUND(
        COALESCE(r.revenue_generated, 0)::numeric 
        / NULLIF(s.total_spend, 0), 2
    ) AS romi

FROM {{ ref('int_channel_spend') }} s
LEFT JOIN {{ ref('int_channel_revenue') }} r
    ON s.channel = r.acquisition_channel
   AND s.spend_month = r.revenue_month