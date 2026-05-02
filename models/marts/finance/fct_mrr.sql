WITH revenue AS (
    SELECT * FROM {{ ref('int_monthly_revenue') }}
),
lagged AS (
    SELECT
        merchant_id,
        month_date,
        total_revenue,
        LAG(total_revenue) OVER (PARTITION BY merchant_id ORDER BY month_date) AS prev_revenue
    FROM revenue
),
movements AS (
    SELECT
        month_date,
        SUM(total_revenue)::numeric AS total_mrr,
        SUM(CASE WHEN COALESCE(prev_revenue, 0) = 0 AND total_revenue > 0 
            THEN total_revenue ELSE 0 END)::numeric AS new_mrr,
        SUM(CASE WHEN total_revenue > prev_revenue 
            THEN total_revenue - prev_revenue ELSE 0 END)::numeric AS expansion_mrr,
        SUM(CASE WHEN total_revenue < prev_revenue AND total_revenue > 0 
            THEN prev_revenue - total_revenue ELSE 0 END)::numeric AS contraction_mrr,
        SUM(CASE WHEN prev_revenue > 0 AND total_revenue = 0 
            THEN prev_revenue ELSE 0 END)::numeric AS churn_mrr
    FROM lagged
    GROUP BY month_date
)
SELECT
    *,
    total_mrr - LAG(total_mrr) OVER (ORDER BY month_date) AS delta_mrr,
    new_mrr + expansion_mrr - contraction_mrr - churn_mrr AS delta_check
FROM movements
ORDER BY month_date DESC