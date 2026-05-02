WITH signup_cohort AS (
    SELECT
        merchant_id,
        segment,
        DATE_TRUNC('month', signup_date)::date AS cohort_month
    FROM {{ ref('stg_merchants') }}
)

SELECT
    c.merchant_id,
    c.segment,
    c.cohort_month,
    r.month_date,
    r.total_revenue,

    EXTRACT(YEAR FROM AGE(r.month_date, c.cohort_month)) * 12 +
    EXTRACT(MONTH FROM AGE(r.month_date, c.cohort_month)) AS month_number

FROM signup_cohort c
LEFT JOIN {{ ref('int_monthly_revenue') }} r
    ON c.merchant_id = r.merchant_id