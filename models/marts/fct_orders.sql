with orders as (

    select * from {{ ref('stg_orders') }}

),

payments as (

    select * from {{ ref('stg_payments') }}

)

select
    o.order_id,
    o.customer_id,
    o.order_date,
    o.order_status,
    o.order_amount,
    p.payment_id,
    p.payment_method,
    p.payment_status,
    p.paid_at
from orders o
left join payments p
    on o.order_id = p.order_id