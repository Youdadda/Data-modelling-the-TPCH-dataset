select *
from {{ ref('stg_tpch_sf1__lineitem') }}
where lineitem_discount > 1.0 
   or lineitem_discount < 0.0