WITH source AS (

    SELECT *
    FROM {{ source('northvale', 'raw_payments') }}

),

renamed AS (

    SELECT
        id AS payment_id,

        order_id,

        LOWER(TRIM(payment_method)) AS payment_method,

        {{ cents_to_dollars('amount_cents') }} AS amount,

        LOWER(TRIM(status)) AS payment_status,

        CAST(created_at AS TIMESTAMP) AS paid_at

    FROM source

)

SELECT *
FROM renamed