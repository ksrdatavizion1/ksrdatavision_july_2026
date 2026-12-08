{% macro cal_exp (date_col, V_days) %}
DATEADD(day, {{date_col}}, {{V_days}})
    -- logic 
{% endmacro %}

{% macro standardize_state(state_column) %}
    INITCAP({{ state_column }})
{% endmacro %}

{% macro mask_data(col) %}
    CONCAT('XXXXX', RIGHT({{col}}, 3))
    
{% endmacro %}