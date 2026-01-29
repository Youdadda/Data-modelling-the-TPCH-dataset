with customer as (
    select
        *
    from 
        {{ source('TPCH', 'customer') }}
),

renamed as (
    select
        c_custkey as customer_key,
        c_name as customer_name,
        c_address as customer_address,
        c_nationkey as customer_nation_key,
        c_phone as customer_phone,
        c_acctbal as customer_account_balance,
        c_mktsegment as customer_market_segment,
        c_comment as customer_comment
    from 
        customer
)

select * from renamed