{{ config(
    materialized='clone',
    clone_of='dbt_ecommerce.fct_orders'
) }}

select * from {{ this }}