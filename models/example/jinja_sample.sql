{#
{% for i in range(10) %}

select {{ i }} as  number {% if not loop.last %}  union all {% endif %}

{% endfor %}

#}

{%  set my_string ='Hello World!'  %}
{{ my_string }}

{% set my_string = 'wow world!' %}
{% set my_2_string = 'dbt project!' %}
{% set my_3_number = 100 %}

{{ my_string }} {{ my_2_string }} success {{ my_3_number }} percentage



{% set my_friends =['a', 'b', 'c','d'] -%}
{{ my_friends[0] }}
{{ my_friends[1] }}
{{ my_friends[2] }}
{{ my_friends[3] }}