select
    o.order_id,
    o.customer_id,
    o.status,
    o.order_date,
    o.priority,
    c.customer_name,
    c.nation_name,
    c.account_balance,
    l.line_number,
    l.part_id,
    l.quantity,
    l.extended_price,
    l.discount,
    l.tax,
    l.return_flag,
    round(
        l.extended_price * (1 - l.discount) * (1 + l.tax), 2
    ) as net_price
from {{ ref('stg_orders') }} o
left join {{ ref('stg_line_items') }} l
    on o.order_id = l.order_id
left join {{ ref('int_customers') }} c
    on o.customer_id = c.customer_id