SELECT
    m.segment,
    m.acquisition_channel,
    COUNT(m.merchant_id) AS total_merchants,
    round(AVG(l.ltv)::numeric,2) AS avg_ltv,
    round(AVG(c.total_cac)::numeric,2) AS avg_cac,
    round(AVG(l.ltv)::numeric / NULLIF(AVG(c.total_cac)::numeric, 0),2) AS ltv_cac_ratio,
    round(SUM(CASE WHEN l.ltv > c.total_cac THEN 1 ELSE 0 END)::numeric 
        / COUNT(*),2) AS profitable_ratio

FROM {{ ref('stg_merchants') }} m
LEFT JOIN {{ ref('int_ltv') }} l USING (merchant_id)
LEFT JOIN {{ ref('int_cac') }} c USING (merchant_id)
GROUP BY 1,2
ORDER BY ltv_cac_ratio DESC