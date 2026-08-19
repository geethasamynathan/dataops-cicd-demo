-- models/marts/customer_sales.sql
select
    customer_id,
    count(*) as order_count,
    sum(amount) as total_sales,
    min(order_date) as first_order_date,
    max(order_date) as latest_order_date
from {{ ref('stg_sales') }}
group by customer_id
