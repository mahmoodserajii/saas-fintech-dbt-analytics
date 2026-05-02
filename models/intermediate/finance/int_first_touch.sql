WITH ranked AS (
    SELECT
        merchant_id,
        channel,
        event_date,
        ROW_NUMBER() OVER (
            PARTITION BY merchant_id
            ORDER BY event_date
        ) AS rn
    FROM {{ ref('stg_marketing_spend') }}
)

SELECT
    merchant_id,
    channel AS acquisition_channel,
    event_date AS first_touch_date
FROM ranked
WHERE rn = 1