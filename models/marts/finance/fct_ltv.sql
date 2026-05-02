WITH trx AS (
    SELECT
        merchant_id,
        SUM(fee_revenue - interchange_cost) AS trx_revenue
    FROM {{ ref('stg_transactions') }}
    GROUP BY 1
),

subs AS (
    SELECT
        merchant_id,
        SUM(price * (
            EXTRACT(YEAR FROM AGE(COALESCE(end_date, CURRENT_DATE), start_date)) * 12 +
            EXTRACT(MONTH FROM AGE(COALESCE(end_date, CURRENT_DATE), start_date))
        )) AS subs_revenue
    FROM {{ ref('stg_subscriptions') }}
    GROUP BY 1
),

cac AS (
    SELECT
        merchant_id,
        SUM(marketing_spend) AS total_cac
    FROM {{ ref('stg_marketing_spend') }}
    GROUP BY 1
)

SELECT
    m.segment,
    m.acquisition_channel,

    AVG(COALESCE(trx.trx_revenue,0) + COALESCE(subs.subs_revenue,0)) AS avg_ltv,
    AVG(cac.total_cac) AS avg_cac,

    AVG(COALESCE(trx.trx_revenue,0) + COALESCE(subs.subs_revenue,0))
    / NULLIF(AVG(cac.total_cac),0) AS ltv_cac_ratio

FROM {{ ref('stg_merchants') }} m
LEFT JOIN trx USING (merchant_id)
LEFT JOIN subs USING (merchant_id)
LEFT JOIN cac USING (merchant_id)

GROUP BY 1,2