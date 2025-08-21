{{ config(
    materialized='table',
    tags=['sales', 'store_performance', 'fact']
) }}

select o.storeid,
sum(oi.quantity*oi.unitprice) as actualsales
from SLEEKMART_OMS.L1_LANDING.ORDERS o
join SLEEKMART_OMS.L1_LANDING.ORDERITEMS oi on o.orderid=oi.orderid
group by 1