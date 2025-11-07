-- {% set foods = ['radish', 'cucumber', 'chicken nugget', 'avocado'] %}
--
-- {%- for food in foods -%}
--   {% if food == 'chicken nugget' %}
--     {%- set food_type = 'snack' -%}
--   {% else %}
--     {%- set food_type = 'vegetable' -%}
--   {%- endif -%}
--   The delicious {{ food }} is my favorite {{ food_type }}
-- {% endfor %}
{{ config(materialized="table")}}

{{ dbt_utils.date_spine(
  datepart="day",
  start_date="cast('2019-01-01' as date)",
  end_date="cast('2020-01-01' as date)"
 )
}}
