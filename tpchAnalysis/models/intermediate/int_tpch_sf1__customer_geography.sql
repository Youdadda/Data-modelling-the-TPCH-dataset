with customers as (
    select * from {{ref('stg_tpch_sf1__customer')}}
),

region as (
    select * from {{ref('stg_tpch_sf1__region')}}
),
nation as (
    select * from {{ref('stg_tpch_sf1__nation')}}
),

final as (
    select 
        c.customer_key,
        c.customer_name,
        c.customer_address,
        c.customer_nation_key,
        coalesce(n.name, 'Unknown nation') as nation_name,
        n.region_key,
        coalesce(r.region_name,'Unknown region') as region_name,
        c.customer_phone,
        c.customer_account_balance,
        c.customer_market_segment,
        c.customer_comment
    from customers c
    left join nation n on c.customer_nation_key = n.nation_key
    left join region r on n.region_key = r.region_key


)

select * from final
