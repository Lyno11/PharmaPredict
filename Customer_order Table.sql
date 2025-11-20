CREATE TABLE CUSTOMER_ORDER
(order_number varchar2(20) PRIMARY KEY,
CUSTOMER_ID  varchar2(15) NOT NULL REFERENCES CUSTOMER (CUSTOMER_ID),
date_placed  timestamp Default SYSTIMESTAMP,
promise_date timestamp DEFAULT SYSTIMESTAMP,
status varchar2(10) NOT NULL CHECK(STATUS IN ('received', 'processing','ready')),
fullfilled_date date ,
total_cost number(2,2) NOT NULL
);