WITH monthly_revenue AS (
    SELECT
        merchant_id,
        SUM(total_revenue) AS lifetime_revenue
    FROM {{ ref('int_total_revenue') }}
    GROUP BY 1
)

SELECT
    m.merchant_id,
    m.segment,
    m.acquisition_channel,
    COALESCE(r.lifetime_revenue, 0)::numeric AS ltv
FROM {{ ref('stg_merchants') }} m
LEFT JOIN monthly_revenue r
    ON m.merchant_id = r.merchant_id