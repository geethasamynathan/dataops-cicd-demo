-- models/staging/stg_sales.sql
select
    order_id,
    customer_id,
    trim(product) as product,
    amount,
    order_date
from {{ source('raw', 'sales') }}
