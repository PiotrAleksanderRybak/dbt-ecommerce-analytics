select
    cast(payment_id as int64) as payment_id,
    cast(order_id as int64) as order_id,
    lower(trim(payment_method)) as payment_method,
    lower(trim(payment_status)) as payment_status,
    cast(paid_at as timestamp) as paid_at
from {{ ref('payments_raw') }}