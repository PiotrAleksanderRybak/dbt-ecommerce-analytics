with customers as (

    select * from {{ ref('stg_customers') }}

),

orders as (

    select * from {{ ref('stg_orders') }}

),

customer_order_stats as (

    select
        customer_id,
        count(order_id) as total_orders,
        sum(case when order_status = 'completed' then order_amount else 0 end) as lifetime_value,
        max(order_date) as last_order_date
    from orders
    group by 1

)

select
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.created_at,
    coalesce(s.total_orders, 0) as total_orders,
    coalesce(s.lifetime_value, 0) as lifetime_value,
    s.last_order_date
from customers c
left join customer_order_stats s
    on c.customer_id = s.customer_id