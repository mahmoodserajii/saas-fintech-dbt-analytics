{% macro month_trunc(column_name) %}
    DATE_TRUNC('month', {{ column_name }})
{% endmacro %}