with actuals as (
    select cast(storeid as number) as storeid
    from {{ ref('actual_sales') }}
    group by 1
),
targets as (
    select cast(trim(StoreID) as number) as storeid
    from {{ ref('salestargets') }}
)
select a.storeid
from actuals a
left join targets t
    on a.storeid = t.storeid
where t.storeid is null
order by a.storeid

