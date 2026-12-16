WITH source AS (

    SELECT *
    FROM {{ source('northvale', 'raw_orders') }}

),

renamed AS (

    SELECT
        id AS order_id,
        customer_id,

        CAST(ordered_at AS TIMESTAMP) AS ordered_at,
        CAST(ordered_at AS DATE) AS order_date,

        LOWER(TRIM(status)) AS order_status,

        CAST(
            shipping_cents / 100.0 AS DECIMAL(16, 2)
        ) AS shipping_amount

    FROM source

)

SELECT *
FROM renamed