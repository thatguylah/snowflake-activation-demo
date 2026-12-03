-- left joins plus coalesce: unknown keys land in an UNKNOWN bucket instead of vanishing
select
    c.c_custkey                         as customer_key,
    coalesce(c.c_mktsegment, 'UNKNOWN') as segment,
    coalesce(n.n_name, 'UNKNOWN')       as nation,
    coalesce(r.r_name, 'UNKNOWN')       as region
from {{ source('tpch', 'customer') }} c
left join {{ source('tpch', 'nation') }} n on n.n_nationkey = c.c_nationkey
left join {{ source('tpch', 'region') }} r on r.r_regionkey = n.n_regionkey
