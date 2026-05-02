SELECT 
    channel,
    {{ month_trunc('event_date') }}::date AS spend_month,
    SUM(marketing_spend) AS total_spend
FROM {{ ref('stg_marketing_spend') }}
GROUP BY 1,2