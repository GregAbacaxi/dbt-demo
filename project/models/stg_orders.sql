/* deduplicate keeping the most recent record per order_id */
with src as (
    select
        order_id,
        customer_id,
        amount,
        created_at,
        row_number() over (partition by order_id order by created_at desc) as rn
    from raw_orders
)

select
    order_id,
    customer_id,
    amount,
    created_at
from src
where rn = 1