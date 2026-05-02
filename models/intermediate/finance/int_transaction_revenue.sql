WITH transactions AS (
    SELECT * FROM {{ ref('stg_transactions') }}
)

SELECT
    merchant_id,
    DATE_TRUNC('month', transaction_date)::date AS month_date,
    SUM(fee_revenue - interchange_cost) AS trx_revenue
FROM transactions
GROUP BY 1,2