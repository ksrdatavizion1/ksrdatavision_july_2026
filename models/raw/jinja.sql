{% set username = 'manoj'%}   -- varuable setting
{%- set max_retries = 5 -%}  -- int
{%- set timeout_seconds = 10.5 -%}  --00 float

Select '{{username}}' as user,
    {{max_retries}} as retry,
    {{timeout_seconds}} as time