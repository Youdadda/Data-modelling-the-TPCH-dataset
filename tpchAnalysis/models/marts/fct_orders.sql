with orders as (
    select order_key, order_date, order_customer_key, item_price, lineitem_quantity, lineitem_part_key, lineitem_supplier_key 
    from {{ref('int_tpch_sf1__order_pricings')}}
),
supply as (
    select supply_cost, part_key, supplier_key
    from {{ref("int_tpch_sf1__supply_cost")}}
),
final as (
    select o.order_key,
        o.order_date,
        o.order_customer_key,
        o.lineitem_part_key,
        o.lineitem_supplier_key,
        o.item_price- (s.supply_cost * o.lineitem_quantity) as order_profit

    from orders o
    join supply s on o.lineitem_part_key = s.part_key
    and o.lineitem_supplier_key = s.supplier_key
)
select * from final