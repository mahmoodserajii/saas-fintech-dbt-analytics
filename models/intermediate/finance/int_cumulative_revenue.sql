WITH base AS (
    SELECT * FROM {{ ref('int_total_revenue') }}
)

SELECT
    merchant_id,
    month_date,
    total_revenue,

    SUM(total_revenue) OVER (
        PARTITION BY merchant_id
        ORDER BY month_date
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS cum_revenue

FROM base