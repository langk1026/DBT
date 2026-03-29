WITH source AS (
    SELECT * FROM {{ source('payments', 'merchants') }}
)

SELECT
    merchantID,
    company,
    agent,
    terminalID
FROM source
