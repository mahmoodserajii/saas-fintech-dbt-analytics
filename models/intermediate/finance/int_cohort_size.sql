SELECT 
    DATE_TRUNC('month', signup_date)::date AS cohort_month,
    segment,
    COUNT(DISTINCT merchant_id) AS cohort_size
FROM {{ ref('stg_merchants') }}
GROUP BY 1,2