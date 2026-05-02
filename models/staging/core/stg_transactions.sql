SELECT
    merchant_id,
    transaction_date::date AS transaction_date,
    fee_revenue,
    interchange_cost
FROM {{ source('raw', 'fact_transactions') }}