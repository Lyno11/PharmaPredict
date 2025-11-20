CREATE TABLE Customer_Order_Detail
(order_number varchar2(20) NOT NULL REFERENCES CUSTOMER_ORDER (ORDER_NUMBER) ,
medication_ID number(11) NOT NULL,
quantity_ordered  number(10)NOT NULL,
subtotal number(2,2) NOT NULL
);