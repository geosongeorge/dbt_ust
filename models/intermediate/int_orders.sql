

with orders as (
        select * from {{ ref('stg_orders') }} )
select 
    orders.order_id,
    orders.customer_id,
    orders.order_date,
    orders.status_code as order_status_code,
    orders.priority_code as order_priority_code,
    orders.ship_priority as order_ship_priority,
    {{ dol_eur('orders.total_price',2) }}  as order_total_price_usd ,
    orders.comment,
    orders.clerk_name
from
    orders
order by
    orders.order_date