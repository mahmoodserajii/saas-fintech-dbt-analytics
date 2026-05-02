WITH date_series AS (
    SELECT 
        GENERATE_SERIES(
            MIN(DATE_TRUNC('month', start_date)),
            DATE_TRUNC('month', CURRENT_DATE),
            '1 month'
        )::date AS month_date
    FROM {{ ref('stg_subscriptions') }}
),

subs_expanded AS (
    SELECT 
        s.merchant_id,
        ds.month_date,
        s.price
    FROM {{ ref('stg_subscriptions') }} s
    JOIN date_series ds
        ON ds.month_date >= DATE_TRUNC('month', s.start_date)
        AND ds.month_date <= COALESCE(
            DATE_TRUNC('month', s.end_date), 
            CURRENT_DATE
        )
)

SELECT
    merchant_id,
    month_date,
    SUM(price) AS subs_revenue
FROM subs_expanded
GROUP BY 1,2
order by 1,2
