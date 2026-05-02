WITH subs AS (
    SELECT * FROM {{ ref('int_subscription_revenue') }}
),

trx AS (
    SELECT * FROM {{ ref('int_transaction_revenue') }}
)

SELECT
    COALESCE(subs.merchant_id, trx.merchant_id) AS merchant_id,
    COALESCE(subs.month_date, trx.month_date) AS month_date,
    COALESCE(subs.subs_revenue, 0) + COALESCE(trx.trx_revenue, 0) AS total_revenue
FROM subs
FULL OUTER JOIN trx
    ON subs.merchant_id = trx.merchant_id
   AND subs.month_date = trx.month_date
