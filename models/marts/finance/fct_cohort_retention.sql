SELECT
    s.channel,
    s.spend_month,
    s.total_spend,
    COALESCE(SUM(r.revenue_generated), 0) AS total_revenue,

    -- ROMI
    ROUND(
        COALESCE(SUM(r.revenue_generated), 0)::numeric 
        / NULLIF(s.total_spend, 0),
    2) AS romi,

    -- Contribution Margin
    ROUND(
        (COALESCE(SUM(r.revenue_generated), 0) - s.total_spend)::numeric,
    2) AS contribution_margin

FROM {{ ref('int_channel_spend') }} s
LEFT JOIN {{ ref('int_channel_revenue') }} r
    ON s.channel = r.acquisition_channel
   AND r.revenue_month >= s.spend_month   

GROUP BY 1,2,3
ORDER BY s.spend_month DESC, romi DESC