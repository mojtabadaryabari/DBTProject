
--{% set var_name = "Hello, World!" %}

--select '{{ var_name }}' as greeting;


{%- set list = [1, 2, 3, 4, 5] -%}


  {% for item in list %}
    select {{ item }} as number{% if not loop.last %} union all {% endif %}
  {% endfor %}

