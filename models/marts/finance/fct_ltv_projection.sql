WITH curve AS (
    SELECT * FROM {{ ref('int_cohort_curve') }}
),

cac AS (
    SELECT 
        DATE_TRUNC('month', signup_date)::date AS cohort_month,
        segment,
        AVG(total_cac)::numeric AS avg_cac
    FROM {{ ref('int_cac') }}
    GROUP BY 1,2
)

SELECT 
    c.cohort_month,
    c.segment,
    ROUND(SUM(c.retention_rate * c.avg_monthly_profit)
         FILTER (WHERE c.month_number <= 12), 2) AS ltv_12m,
    ROUND(SUM(c.retention_rate * c.avg_monthly_profit)
         FILTER (WHERE c.month_number <= 24), 2) AS ltv_24m,
    ROUND(SUM(c.retention_rate * c.avg_monthly_profit) 
         FILTER (WHERE c.month_number <= 24)/ NULLIF(cac.avg_cac, 0), 2) AS ltv_cac_ratio_24m
FROM curve c
LEFT JOIN cac
    ON c.cohort_month = cac.cohort_month
    AND c.segment = cac.segment

GROUP BY 1,2, cac.avg_cac
ORDER BY 1 DESC, 2