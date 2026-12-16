{% if is_incremental() %}
where ordered_at >=
    {{ dbt.dateadd('day', -7, '(select max(ordered_at) from ' ~ this ~ ')') }}
{% endif %}