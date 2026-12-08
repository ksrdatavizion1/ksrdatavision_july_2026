
select * from {{ ref('prod_cust') }} where len(phone) != 10