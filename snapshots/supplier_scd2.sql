{% snapshot SUPPLY_ORDERS_scd2_col %}
    {{
        config(
            target_schema='RAW_SCHEMA',
            target_database='DBT_LABS',
            unique_key='ORDER_ID',
            strategy="check",
            check_cols=["SUPPLIER_NAME", "PRODUCT_NAME", "QUANTITY", "UNIT_COST", "TOTAL_COST", "STATUS", "DELIVERY_DATE"],
            hard_deletes= 'invalidate'
        )
    }}

    select
        order_id,
        supplier_id,
        supplier_name,
        product_id,
        product_name,
        warehouse_id,
        warehouse_region,
        order_date,
        delivery_date,
        quantity,
        unit_cost,
        total_cost,
        status,
        updated_at 
        from {{ source('raw_data', 'supply') }}
 {% endsnapshot %}