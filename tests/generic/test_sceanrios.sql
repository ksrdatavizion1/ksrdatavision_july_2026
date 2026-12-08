{% test value_range (model, column_name, min_v, max_v)%}

Select * from {{model}} 
where {{column_name}} < {{min_v}}
OR {{column_name}} > {{max_v}}
OR {{column_name}} is Null 

{% endtest%}


{% test value_len(model, column_name) %}

SELECT *
FROM {{ model }}
WHERE LENGTH({{ column_name }}) != 10

{% endtest %}