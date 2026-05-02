SELECT
    ft.acquisition_channel,
    tr.month_date AS revenue_month,
    SUM(tr.total_revenue) AS revenue_generated
FROM {{ ref('int_total_revenue') }} tr
JOIN {{ ref('int_first_touch') }} ft
    ON tr.merchant_id = ft.merchant_id
WHERE tr.month_date >= ft.first_touch_date
GROUP BY 1,2