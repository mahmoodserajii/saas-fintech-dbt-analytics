SELECT
    merchant_id,
    month_date,
    total_revenue
FROM {{ ref('int_total_revenue') }}