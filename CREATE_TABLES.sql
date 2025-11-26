-- DANTE: MANUFACTURER TABLE --
Create table Manufacturer
(
    manufacturerID VARCHAR2(6),
    name VARCHAR2(255) NOT NULL,
    phone VARCHAR2(20) NOT NULL,
    email VARCHAR2(255) NOT NULL,
    address VARCHAR2(255) NOT NULL,
	    CONSTRAINT manufacturer_manufacturerID_pk PRIMARY KEY(manufacturerID),
	    CONSTRAINT manufacturer_email_ck
		    CHECK (email LIKE '%@%' AND email LIKE '%.%')
);

-- DANTE: MEDICATION TABLE--
CREATE table Medication
(
    ndcCode NUMBER(11),
    name VARCHAR2(255) NOT NULL,
    expiration_date DATE DEFAULT SYSDATE+365 NOT NULL,
    type VARCHAR2(10),
    manufacturerID VARCHAR2(6) NOT NULL REFERENCES Manufacturer(manufacturerID), --1-M
    format VARCHAR2(20),
    price NUMBER(10,2),
    quantity_available NUMBER(10) NOT NULL,
    description VARCHAR2(255),
        CONSTRAINT medication_ndccode_pk PRIMARY KEY(ndcCode),
        CONSTRAINT medication_type_ck
            CHECK (type IN ('brand', 'compounded', 'generic')),
        CONSTRAINT medication_format_ck
            CHECK (format IN ('oral', 'parenteral', 'topical', 'inhalation', 'other'))
);

--DANTE SUPPLIER TABLE--
CREATE TABLE Supplier
(
    supplierID VARCHAR2(6),
    name VARCHAR2(255) NOT NULL,
    phone VARCHAR2(20) NOT NULL,
    email VARCHAR2(255) NOT NULL,
    address VARCHAR2(255) NOT NULL,
        CONSTRAINT supplier_supplierID_pk PRIMARY KEY(supplierID),
        CONSTRAINT supplier_email_ck
            CHECK (email LIKE '%@%' AND email LIKE '%.%')
);

--DANTE INVENTORY TABLE--
CREATE table Inventory
(
    inventoryID VARCHAR2(10),
    medicationID NUMBER(11) NOT NULL REFERENCES Medication(ndcCode), --1-M
    min_quantity NUMBER(10) NOT NULL,
    current_stock NUMBER(10) NOT NULL,
    reorder_level NUMBER(10) NOT NULL, --note: this is the number of units that triggers reorders
    location VARCHAR2(10),
        CONSTRAINT inventory_inventoryid PRIMARY KEY(inventoryID),
        CONSTRAINT inventory_location_ck
            CHECK (location IN ('stockroom', 'warehouse'))
);

-- PATRICK TODO: WAREHOUSE_ORDER TABLE --
CREATE TABLE Warehouse_Order
(
    warehouse_order_ID VARCHAR2(10),
    medicationID NUMBER(11) NOT NULL REFERENCES Medication(ndcCode), 
    supplierID VARCHAR2(6) NOT NULL REFERENCES Supplier(supplierID),
    stock_on_order NUMBER(10) NOT NULL,
    delivery_date DATE DEFAULT SYSDATE+5,
        CONSTRAINT warehouse_order_id_pk PRIMARY KEY(warehouse_order_ID)
);


--DANTE PURCHASE_ORDER TABLE-- 
CREATE table Purchase_Order(
    orderID VARCHAR2(10) NOT NULL,
    supplierID VARCHAR2(6) NOT NULL REFERENCES Supplier(supplierID), --1-M
    order_date DATE DEFAULT SYSDATE NOT NULL,
    estimated_delivery DATE DEFAULT SYSDATE+2,
    status VARCHAR2(10) NOT NULL,
    total_cost NUMBER(10,2),
        CONSTRAINT purchase_order_orderid_pk PRIMARY KEY(orderID),
        CONSTRAINT inventory_status_ck
            CHECK (status IN ('placed','processing','shipped','delivered'))
);

--DANTE PURCHASE ORDER DETAIL TABLE--
create table Purchase_Order_Detail(
    orderID VARCHAR2(10) NOT NULL REFERENCES Purchase_Order(orderID), --1-M
    medicationID NUMBER(11) NOT NULL REFERENCES Medication(ndcCode), --1-M
    quantity NUMBER(10) NOT NULL,
    unit_cost NUMBER(10,2) NOT NULL,
    total_cost NUMBER(10,2) NOT NULL,
        CONSTRAINT purchase_order_detail_composite_pk PRIMARY KEY(orderID, medicationID)
);

-- LYNO: CUSTOMER TABLE --
CREATE TABLE CUSTOMER
( 
    CUSTOMER_ID VARCHAR2(15) PRIMARY KEY,
    NAME VARCHAR2(255) NOT NULL,
    PHONE VARCHAR2(20) NOT NULL,
    EMAIL VARCHAR2(255)NOT NULL CHECK(EMAIL LIKE '%@%' AND EMAIL LIKE '%.%'),
    ADDRESS VARCHAR2(255) NOT NULL,
    DATE_OF_BIRTH DATE NOT NULL
);

-- LYNO: CUSTOMER_ORDER TABLE --
CREATE TABLE CUSTOMER_ORDER
(
    order_number varchar2(20) PRIMARY KEY,
    CUSTOMER_ID  varchar2(15) NOT NULL REFERENCES CUSTOMER (CUSTOMER_ID),
    date_placed  timestamp Default SYSTIMESTAMP,
    promise_date timestamp DEFAULT SYSTIMESTAMP,
    status varchar2(10) NOT NULL CHECK(STATUS IN ('received', 'processing','ready')),
    fullfilled_date date ,
    total_cost number(10,2) NOT NULL -- Changed from 2,2 to 10,2
);

-- LYNO: CUSTOMER_ORDER_DETAILS TABLE --
CREATE TABLE Customer_Order_Detail
(
    order_number varchar2(20) NOT NULL REFERENCES CUSTOMER_ORDER (ORDER_NUMBER) ,
    medication_ID number(11) NOT NULL,
    quantity_ordered  number(10)NOT NULL,
    subtotal number(10,2) NOT NULL -- Changed from 2,2 to 10,2
);
-- PATRICK TODO: DISPOSALS TABLE --
CREATE TABLE Disposals
(
    disposal_ID VARCHAR2(10),
    medicationID NUMBER(11) NOT NULL REFERENCES Medication(ndcCode),
    expiration_date DATE NOT NULL,
    quantity NUMBER(10) NOT NULL,
    disposal_date DATE DEFAULT SYSDATE NOT NULL,
    reason VARCHAR2(255),
        CONSTRAINT disposals_disposal_id_pk PRIMARY KEY(disposal_ID)
);
-- PATRICK TODO: WAREHOUSE_LOG TABLE --
CREATE TABLE Warehouse_Log
(
    logID VARCHAR2(10),
    warehouse_order_ID VARCHAR2(10) NOT NULL REFERENCES Warehouse_Order(warehouse_order_ID),
    medicationID NUMBER(11) NOT NULL REFERENCES Medication(ndcCode),
    quantity_received NUMBER(10),
    status VARCHAR2(255),
    date_closed DATE,
    notes VARCHAR2(255),
    author VARCHAR2(255),
    log_date TIMESTAMP, 
        CONSTRAINT warehouse_log_logID_pk PRIMARY KEY(logID)
);