{{ config(
    tags=['Revenue']
) }}

SELECT
    OS.CustomerID,
    C.CUSTOMER_NAME,
    SUM(OS.OrderCount) AS OrderCount,
    SUM(OS.Revenue) AS Revenue
FROM
    {{ ref('orders_fact') }} OS
JOIN
    {{ ref('customer_stg') }} C ON OS.CustomerID = C.CustomerID
GROUP BY
    OS.CustomerID,
    C.CUSTOMER_NAME

    