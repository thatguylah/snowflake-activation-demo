{{ config(unique_key=['order_date','region','nation','segment']) }}

-- Business rules, signed off and documented in schema.yml:
--   1. returned lines (return_flag = 'R') are excluded
--   2. pending orders (status 'P') are excluded
with lines as (
    select * from {{ ref('stg_lineitem') }} where return_flag <> 'R'
),
orders as (
    select * from {{ ref('stg_orders') }} where order_status in ('F','O')
    {% if is_incremental() %}
      -- lookback window, the knob the Apple story was about
      and order_date >= (select dateadd(day, -{{ var('lookback_days', 7) }}, max(order_date)) from {{ this }})
    {% endif %}
)
select
    o.order_date, g.region, g.nation, g.segment,
    sum(l.net_amount)::number(18,2)     as net_revenue,
    sum(l.units)::number(18,2)          as units,
    count(distinct o.order_key)         as orders
from lines l
join orders o                       on o.order_key = l.order_key
left join {{ ref('stg_customer_geo') }} g on g.customer_key = o.customer_key
group by 1,2,3,4
