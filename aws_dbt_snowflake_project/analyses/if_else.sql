--{% set accomodates = 2 %}
{% set flag = 0 %}

select * from  {{ ref('bronze_listings') }}
{% if flag == 1%}
where bedrooms > 1
{% else %}
where bedrooms = 1
{% endif %}

--where ACCOMMODATES  > {{accomodates}};