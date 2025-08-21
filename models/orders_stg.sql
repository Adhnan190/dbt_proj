{{ config(
    tags=['status', 'order_status', 'order_stg']
) }}

select
    ORDERID,
	ORDERDATE,
	CUSTOMERID,
	EMPLOYEEID,
	STOREID,
	STATUS as STATUSCD,
    CASE
        WHEN STATUS = '01' THEN 'In Progress'
        WHEN STATUS = '02' THEN 'Completed'
        WHEN STATUS = '03' THEN 'Cancelled'
        ELSE NULL
    END AS statusdesc,
    UPDATED_AT
from SLEEKMART_OMS.L1_LANDING.ORDERS

