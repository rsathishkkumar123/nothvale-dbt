{% macro cents_to_dollars(column_name) %}

    CAST(
        ({{ column_name }}) / 100.0
        AS DECIMAL(16, 2)
    )

{% endmacro %}