SELECT *
FROM {{ source('northvale', 'raw_orders') }}