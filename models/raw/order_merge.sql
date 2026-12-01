{{
    config(
        query_tag = 'dbt',
        incremental_predicates = ["DBT_INTERNAL_DEST.order_date >= dateadd(day, -30, current_date)"],
        on_schema_change = 'sync_all_columns'
    )
}}

SELECT
*
  from {{ source('raw_data', 'ord') }}

  {% if is_incremental() %}
    where order_date >=(dateadd(day, -30, current_date))
  {% endif %}