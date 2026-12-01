{{
    config(
        materialized='incremental',
        incremental_strategy = "delete+insert",
        unique_key = 'order_id',
        query_tag = 'dbt'
    )
}}

SELECT
  order_id,
  customer_id,
  order_date,
  order_status,
  amount
  from {{ source('raw_data', 'ord') }}

--   {% if is_incremental() %}
--     where order_id >(select MAX(order_id) from {{this}})
--   {% endif %}