
with part_supplier as (
    select * from {{ref('stg_tpch_sf1__partsupp')}}
),
final as (
    select
    {{ dbt_utils.generate_surrogate_key(['part_key', 'supplier_key']) }} as supply_cost_key,
        part_key,
        supplier_key,
        supply_cost,
    from part_supplier ps 
)
select * from final