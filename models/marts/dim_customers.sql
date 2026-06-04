{{ config(materialized='table') }}

select
    customer_id,
    customer_name,
    account_balance,
    nation_name,
    count(distinct order_id)  as total_orders,
    sum(net_price)            as total_spend,
    min(order_date)           as first_order_date,
    max(order_date)           as last_order_date
from {{ ref('int_order_items') }}
group by 1, 2, 3, 4