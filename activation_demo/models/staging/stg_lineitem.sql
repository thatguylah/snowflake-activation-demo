select
    l_orderkey                              as order_key,
    l_linenumber                            as line_number,
    l_extendedprice * (1 - l_discount)      as net_amount,
    l_quantity                              as units,
    l_returnflag                            as return_flag
from {{ source('tpch', 'lineitem') }}
