select
    cast(customer_id as int64) as customer_id,
    trim(first_name) as first_name,
    trim(last_name) as last_name,
    lower(trim(email)) as email,
    cast(created_at as timestamp) as created_at
from {{ ref('customers_raw') }}