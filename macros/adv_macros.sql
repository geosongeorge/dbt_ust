
{% macro loaddata (path, table, form) %}
    COPY INTO {{ table }} FROM @{{ path }} FILE_FORMAT = {{ form }}
{% endmacro %}