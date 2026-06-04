{{ config(materialized='table') }}

select
    nation_name,
    date_trunc('month', order_date) as order_month,
    sum(net_price)                  as net_revenue,
    count(distinct order_id)        as total_orders,
    sum(quantity)                   as total_quantity
from {{ ref('int_order_items') }}
group by 1, 2