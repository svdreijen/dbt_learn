{{
  config(
    materialized='incremental',
    unique_key = 'order_id',
    incremental_strategy = 'insert_overwrite',
    on_schema_change = 'append_new_columns'
  )
}}

with orders as 
(
  select * from {{ ref('stg_jaffle_shop__orders')}}
),

payments as
(
  select * from {{ ref('stg_stripe__payments')}}
),

payment_per_order as 
(
  select 
      order_id
    , sum(case when status = 'success' then amount end) as amount
  from payments
  group by order_id
),

fct_orders as 
(
  select
      order_id
    , customer_id
    , order_date
    , coalesce(pay.amount, 0) as amount
  from orders
  left join payment_per_order pay using (order_id)
)

select * from fct_orders
{% if is_incremental() %}
  where order_date >= (select date(max(cast(order_date as string))) from {{ this }})
{% endif %}
order by order_date desc
