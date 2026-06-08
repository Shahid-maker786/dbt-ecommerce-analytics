{{ config(materialized='table',
    cluster_by=['order_date', 'status']
) }}


select
    order_id,
    customer_id,
    status,
    order_date,
    priority,
    sum(extended_price)  as gross_revenue,
    sum(net_price)       as net_revenue,
    sum(quantity)        as total_quantity,
    count(line_number)   as total_line_items
from {{ ref('int_order_items') }}
group by 1, 2, 3, 4, 5