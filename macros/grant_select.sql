{#
Does not actually work as native spark does not support giving grants
#}

{% macro grant_select(schema=target.schema, role=target.role) %}

  {% set sql %}
    grant usage on schema {{ schema }} to role {{ role }}
    grant select on all tables in schema {{ schema }} to role {{ role }}
    grant select on all views in schema {{ schema }} to role {{ role }}
  {% endset %}

  {{ log('Granting select on schem ' ~ schema ~ 'to role' ~ role, info=True) }}
  {% do run_query(sql) %}

{% endmacro %}
