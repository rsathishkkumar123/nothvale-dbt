WITH source AS (

    SELECT *
    FROM {{ source('northvale', 'raw_order_items') }}

),

renamed AS (

    SELECT
        id AS order_item_id,

        order_id,

        sku AS product_sku,

        UPPER(TRIM(category_code)) AS category_code,

        quantity,

        {{ cents_to_dollars('unit_price_cents') }} AS unit_price,

        {{ cents_to_dollars('quantity * unit_price_cents') }} AS line_amount

    FROM source

)

SELECT *
FROM renamed