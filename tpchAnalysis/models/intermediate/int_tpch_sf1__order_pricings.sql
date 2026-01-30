with orders as (
    select * from {{ref('stg_tpch_sf1__orders')}}
),
lineitem as (
    select * from {{ref('stg_tpch_sf1__lineitem')}}
),
-- Rectifyi as7bi bghina taman dyal kola item
final as (
    select 
        {{ dbt_utils.generate_surrogate_key(['o.order_key', 'l.lineitem_line_number']) }} as order_item_key,
        o.order_key,
        o.order_customer_key,
        l.lineitem_extended_price * (1 -l.lineitem_discount) * (1 + l.lineitem_tax) as item_price,
        l.lineitem_discount as discount,
        l.lineitem_tax as tax,
        l.lineitem_part_key,
        l.lineitem_line_number,
        l.lineitem_supplier_key,
        l.lineitem_quantity,
        o.order_date,

    from orders o
    join lineitem l on o.order_key = l.lineitem_order_key

)   

select * from final