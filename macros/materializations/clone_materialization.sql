{% materialization clone, adapter='snowflake' %}

  {%- set target_relation = this.incorporate(type='table') -%}
  {%- set source_relation = config.get('clone_of') -%}

  {% call statement('main') %}
      create or replace transient table {{ target_relation }}
      clone {{ source_relation }}
  {% endcall %}

  {{ return({'relations': [target_relation]}) }}

{% endmaterialization %}