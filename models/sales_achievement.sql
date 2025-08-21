{{ config(
    materialized='table',
    tags=['achievements', 'store_performance']
) }}


with actuals as (
    select
        cast(storeid as number) as storeid,
        cast(actualsales as number) as actualsales
    from {{ ref('actual_sales') }}
),
targets as (
    select
        cast(trim(StoreID) as number) as storeid,
        cast(trim(SalesTarget) as number) as salestarget
    from {{ ref('salestargets') }}
)
select
    a.storeid,
    a.actualsales,
    t.salestarget,
    case
        when t.salestarget is null or t.salestarget = 0 then null
        else round((a.actualsales / t.salestarget) * 100, 2)
    end as percentage_achieved
from actuals a
left join targets t
    on a.storeid = t.storeid

