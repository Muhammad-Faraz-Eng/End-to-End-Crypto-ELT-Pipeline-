{% macro flatten_json(column_name, keys)  %}
    {% for key in keys %}
        JSON_VALUE({{column_name}}, '$.{{key}}') as {{key}}
        {%- if not loop.last %}
            ,
        {%- endif %}
    {% endfor %}
{% endmacro %}