WITH source AS (
    SELECT * FROM {{ source('payments', 'transactions') }}
)

SELECT
    tranID,
    merchantID,
    channel,
    currency,
    integration_type,
    bill_amt,
    channel_cost,
    gross_profit
FROM source
