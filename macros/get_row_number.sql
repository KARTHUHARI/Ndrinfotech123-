{% macro get_row_number() %}
    {% if target.type == 'snowflake' %}
        ROW_NUMBER() OVER (PARTITION BY id ORDER BY created_at DESC)
    {% else %}
        RANK() OVER (PARTITION BY id ORDER BY created_at DESC)
    {% endif %}
{% endmacro %}
        