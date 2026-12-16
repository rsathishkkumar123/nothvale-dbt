WITH source AS (

    SELECT *
    FROM {{ source('northvale', 'raw_customers') }}

),

renamed AS (

    SELECT
        id AS customer_id,

        first_name,

        last_name,

        LOWER(TRIM(email)) AS email,

        UPPER(TRIM(province)) AS province_code,

        CAST(signup_at AS TIMESTAMP) AS signup_at,

        CAST(signup_at AS DATE) AS signup_date,

        UPPER(TRIM(marketing_opt_in)) = 'Y'
            AS is_marketing_opt_in

    FROM source

)

SELECT *
FROM renamed