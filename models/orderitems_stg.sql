{{ config(
    tags=['order_items','order_details']
) }}

SELECT
    OrderItemID,
    OrderID,
    ProductID,
    Quantity,
    UnitPrice,
    Quantity * UnitPrice AS TotalPrice,
    Updated_at
FROM
    SLEEKMART_OMS.L1_LANDING.ORDERITEMS