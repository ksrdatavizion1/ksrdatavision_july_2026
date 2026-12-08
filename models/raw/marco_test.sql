Select *,{{standardize_state('STATE')}}, {{mask_data('mobile_number')}}

 from {{ source('raw_data', 'tele_customer') }}

 --- Snowflake --- policy 