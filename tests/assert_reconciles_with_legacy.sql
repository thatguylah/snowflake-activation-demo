-- The parity check from the Apple PoV, as a test: fails if any grain differs by more than 0.01%
select coalesce(n.order_date, o.order_date) as order_date,
       coalesce(n.nation, o.nation)         as nation,
       coalesce(n.segment, o.segment)       as segment,
       n.net_revenue as dbt_rev, o.net_revenue as legacy_rev
from {{ ref('fct_daily_sales') }} n
full outer join ACTIVATION_DEMO.LEGACY.DAILY_SALES o
  on n.order_date = o.order_date and n.nation = o.nation and n.segment = o.segment
where abs(coalesce(n.net_revenue,0) - coalesce(o.net_revenue,0))
      > 0.0001 * greatest(abs(coalesce(o.net_revenue,0)), 1)
