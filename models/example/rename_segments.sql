select c_custkey, C_MKTSEGMENT, 
{{ rename_segments("c_mktsegment") }} mkt_segment_adjusted
from raw.jaffle_shop.customer
