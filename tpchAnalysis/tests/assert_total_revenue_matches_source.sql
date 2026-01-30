with source_total as (
    select sum(lineitem_extended_price) as gross_revenue 
    from {{ ref('stg_tpch_sf1__lineitem') }}
),

mart_total as (

    select sum(item_price / (1-discount) / (1+tax)) as derived_revenue
    from {{ ref('int_tpch_sf1__order_pricings') }}
)

select *  
from source_total, mart_total
where abs(gross_revenue - derived_revenue) > 0.01