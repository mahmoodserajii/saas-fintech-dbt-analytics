SELECT 
    ca.cohort_month,
    ca.segment,
    ca.month_number,

    (COUNT(DISTINCT ca.merchant_id) 
        FILTER (WHERE ca.total_revenue > 0)::float 
        / cs.cohort_size)::numeric AS retention_rate,

    (AVG(ca.total_revenue) 
        FILTER (WHERE ca.total_revenue > 0))::numeric AS avg_monthly_profit

FROM {{ ref('int_cohort_activity') }} ca
JOIN {{ ref('int_cohort_size') }} cs
    ON ca.cohort_month = cs.cohort_month
    AND ca.segment = cs.segment

WHERE ca.month_number >= 0

GROUP BY 1,2,3, cs.cohort_size