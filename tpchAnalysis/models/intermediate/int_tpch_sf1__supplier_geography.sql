with supplier as(
    select * from {{ref('stg_tpch_sf1__supplier')}}
),
nation as(
    select * from {{ref('stg_tpch_sf1__nation')}}
),
region as(
    select * from {{ref('stg_tpch_sf1__region')}}
),
final as(
    select
        s.supplier_key,
        s.name,
        s.address,
        s.nation_key,
        coalesce(n.name,'Unknown nation') as nation_name,
        n.region_key,
        coalesce(r.region_name,'Unknown region') as region_name,
        s.phone_number,
        s.account_balance,
        s.comment
    from supplier s
    left join nation n on s.nation_key = n.nation_key
    left join region r on n.region_key = r.region_key
)
select * from final