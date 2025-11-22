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

INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU01', 'Global Pharma Inc.', 18005550101, 'global@pharma.com', '100 Innovation Dr, Science City');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU02', 'Health Solutions LLC', 18005550202, 'health@solutions.net', '250 Wellness Ave, Med Town');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU03', 'Compounding Masters', 18005550303, 'masters@compounding.org', '75 Research Rd, Pharma Park');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU04', 'Biotech Innovations', 18005550404, 'biotech@innovate.biz', '45 Lab Lane, Genome Heights');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU05', 'Eastern Medicine Co.', 18005550505, 'eastern@med.co', '30 Sunrise Blvd, Nature Bay');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU06', 'Precision Labs', 18005550606, 'precision@labs.com', '99 Test St, Testing Grounds');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU07', 'United Drugs Group', 18005550707, 'united@drugs.net', '12 Global Pkwy, World Port');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU08', 'Pioneer Sciences', 18005550808, 'pioneer@science.com', '88 Discovery Way, Future Valley');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU09', 'Herbal Remedies Inc.', 18005550909, 'herbal@remedies.org', '55 Green St, Garden City');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MANU10', 'Quick Cure Corp.', 18005551010, 'quick@cure.biz', '20 Speedy Ave, Fast Lane');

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

INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000111, 'PainAway 500mg', SYSDATE + 700, 'brand', 'MANU01', 'oral', 15.99, 5000, 'Fast-acting pain reliever.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000222, 'VitaBoost C', SYSDATE + 900, 'generic', 'MANU02', 'oral', 8.50, 12000, 'Daily vitamin C supplement.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000333, 'SkinGuard Cream', SYSDATE + 500, 'compounded', 'MANU03', 'topical', 24.75, 800, 'Dermatologist-prescribed cream.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000444, 'Allergy Relief 10', SYSDATE + 800, 'generic', 'MANU01', 'oral', 4.99, 6500, 'Non-drowsy antihistamine.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000555, 'Nebulizer Sol.', SYSDATE + 300, 'brand', 'MANU02', 'inhalation', 35.00, 1500, 'Solution for asthma treatment.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description)
VALUES (1000666, 'IM Antibiotic', SYSDATE + 450, 'generic', 'MANU03', 'parenteral', 110.25, 300, 'Intramuscular injection.');

CREATE TABLE CUSTOMER
( CUSTOMER_ID VARCHAR2(15) PRIMARY KEY,
NAME VARCHAR2(255) NOT NULL,
PHONE NUMBER(20) NOT NULL,
EMAIL VARCHAR2(255)NOT NULL CHECK(EMAIL LIKE '%@%' AND EMAIL LIKE '%.%'),
ADDRESS VARCHAR2(255) NOT NULL,
DATE_OF_BIRTH DATE NOT NULL 
);

CREATE TABLE CUSTOMER_ORDER
(order_number varchar2(20) PRIMARY KEY,
CUSTOMER_ID varchar2(15) NOT NULL REFERENCES CUSTOMER (CUSTOMER_ID),
date_placed timestamp Default SYSTIMESTAMP,
promise_date timestamp DEFAULT SYSTIMESTAMP,
status varchar2(10) NOT NULL CHECK(STATUS IN ('recieved', 'processing','ready')),
fullfilled_date date ,
total_cost number(12,2) NOT NULL
);

CREATE TABLE Customer_Order_Detail
(order_number varchar2(20) NOT NULL REFERENCES CUSTOMER_ORDER (ORDER_NUMBER) ,
Medication_ID number(11) NOT NULL REFERENCES Medication (ndcCode),
quantity_ordered number(10)NOT NULL,
subtotal number(12,2) NOT NULL,
    CONSTRAINT PK_Customer_Order_Detail PRIMARY KEY (order_number, medication_ID)
);

INSERT INTO CUSTOMER (CUSTOMER_ID, NAME, PHONE, EMAIL, ADDRESS, DATE_OF_BIRTH)
VALUES ('CUST001', 'Alice Johnson', 5551234567, 'alice.johnson@example.com',
        '123 Maple Street, Springfield', TO_DATE('1990-04-15','YYYY-MM-DD'));

INSERT INTO CUSTOMER (CUSTOMER_ID, NAME, PHONE, EMAIL, ADDRESS, DATE_OF_BIRTH)
VALUES ('CUST002', 'Michael Rivera', 5559876543, 'michael.rivera@example.net',
        '250 Oak Avenue, Rivertown', TO_DATE('1985-09-30','YYYY-MM-DD'));

INSERT INTO CUSTOMER (CUSTOMER_ID, NAME, PHONE, EMAIL, ADDRESS, DATE_OF_BIRTH)
VALUES ('CUST003', 'Sofia Martinez', 5554421133, 'sofia.martinez@example.org',
        '456 Pine Drive, Lakeside', TO_DATE('1992-12-05','YYYY-MM-DD'));

INSERT INTO CUSTOMER (CUSTOMER_ID, NAME, PHONE, EMAIL, ADDRESS, DATE_OF_BIRTH)
VALUES ('CUST004', 'James Anderson', 5557654433, 'james.anderson@example.com',
        '789 Cedar Road, Hillview', TO_DATE('1988-02-20','YYYY-MM-DD'));

INSERT INTO CUSTOMER (CUSTOMER_ID, NAME, PHONE, EMAIL, ADDRESS, DATE_OF_BIRTH)
VALUES ('CUST005', 'Emma Brown', 5553342211, 'emma.brown@example.com',
        '22 Birch Lane, Meadowville', TO_DATE('1995-07-18','YYYY-MM-DD'));


INSERT INTO CUSTOMER_ORDER
(order_number, customer_id, date_placed, promise_date, status, fullfilled_date, total_cost)
VALUES ('ORD001', 'CUST001', SYSTIMESTAMP - 10, SYSTIMESTAMP - 7, 'ready',
        TO_DATE('2025-01-10','YYYY-MM-DD'), 45.97);

INSERT INTO CUSTOMER_ORDER
(order_number, customer_id, date_placed, promise_date, status, fullfilled_date, total_cost)
VALUES ('ORD002', 'CUST002', SYSTIMESTAMP - 5, SYSTIMESTAMP + 2, 'processing',
        NULL, 35.49);

INSERT INTO CUSTOMER_ORDER
(order_number, customer_id, date_placed, promise_date, status, fullfilled_date, total_cost)
VALUES ('ORD003', 'CUST003', SYSTIMESTAMP - 20, SYSTIMESTAMP - 15, 'ready',
        TO_DATE('2025-01-02','YYYY-MM-DD'), 133.25);

INSERT INTO CUSTOMER_ORDER
(order_number, customer_id, date_placed, promise_date, status, fullfilled_date, total_cost)
VALUES ('ORD004', 'CUST004', SYSTIMESTAMP - 3, SYSTIMESTAMP + 4, 'recieved',
        NULL, 24.75);

INSERT INTO CUSTOMER_ORDER
(order_number, customer_id, date_placed, promise_date, status, fullfilled_date, total_cost)
VALUES ('ORD005', 'CUST005', SYSTIMESTAMP - 12, SYSTIMESTAMP - 9, 'ready',
        TO_DATE('2025-01-05','YYYY-MM-DD'), 150.00);


INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
    VALUES ('ORD001', 1000111, 2, 31.98);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
     VALUES ('ORD001', 1000444, 1, 4.99);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
     VALUES ('ORD001', 1000222, 1, 8.50);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
VALUES ('ORD002', 1000222, 2, 17.00);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
    VALUES ('ORD002', 1000444, 3, 14.97);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
     VALUES ('ORD002', 1000555, 1, 35.00);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
VALUES ('ORD003', 1000666, 1, 110.25);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
VALUES ('ORD003', 1000333, 1, 24.75);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
VALUES ('ORD004', 1000333, 1, 24.75);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
VALUES ('ORD005', 1000111, 5, 79.95);

INSERT INTO Customer_Order_Detail
(order_number, medication_id, quantity_ordered, subtotal)
VALUES ('ORD005', 1000555, 2, 70.00);