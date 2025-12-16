-- 1. POPULATE MANUFACTURER (Existing 5)
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MF001', 'BioHealth Solns', '555-0101', 'contact@biohealth.com', '123 Science Dr, Boston, MA');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MF002', 'MediLife Global', '555-0102', 'support@medilife.com', '456 Wellness Way, San Diego, CA');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MF003', 'Apex Pharma', '555-0103', 'sales@apexpharma.com', '789 Cure Blvd, Chicago, IL');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MF004', 'Zenith Labs', '555-0104', 'info@zenithlabs.com', '321 Research Rd, Austin, TX');
INSERT INTO Manufacturer (manufacturerID, name, phone, email, address)
VALUES ('MF005', 'Nova Nord', '555-0105', 'partners@novanord.com', '654 Health St, Seattle, WA');

-- 2. POPULATE SUPPLIER (10 Total - 5 New)
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP001', 'Global Pharma Supply', '555-0201', 'orders@gpsupply.com', '100 Logistics Ln, Memphis, TN');
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP002', 'QuickRx Logistics', '555-0202', 'help@quickrx.com', '200 Cargo Ct, Miami, FL');
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP003', 'MediChain Dist', '555-0203', 'support@medichain.com', '300 Supply St, Dallas, TX');
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP004', 'HealthSource Inc', '555-0204', 'sales@healthsource.com', '400 Warehouse Way, Phoenix, AZ');
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP005', 'Prime Meds Whol', '555-0205', 'contact@primemeds.com', '500 Distro Dr, Atlanta, GA');
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP006', 'Direct RX Dist', '555-0206', 'orders@directrx.com', '600 Market St, Philadelphia, PA');
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP007', 'Valley Med Supply', '555-0207', 'info@valleymed.com', '700 River Rd, Sacramento, CA');
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP008', 'Cardinal Logs', '555-0208', 'dispatch@cardinal.com', '800 North Ave, Columbus, OH');
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP009', 'McKesson Core', '555-0209', 'support@mckessoncore.com', '900 South Blvd, Charlotte, NC');
INSERT INTO Supplier (supplierID, name, phone, email, address) VALUES ('SUP010', 'Amerisource X', '555-0210', 'sales@amerisourcex.com', '1000 East Dr, Detroit, MI');


-- 3. POPULATE MEDICATION (35 Total - 25 New)
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (60505013401, 'Amoxicillin 500mg', SYSDATE+500, 'generic', 'MF001', 'oral', 15.50, 2000, 'Antibiotic.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (68180051301, 'Lisinopril 10mg', SYSDATE+400, 'generic', 'MF002', 'oral', 12.00, 1500, 'ACE inhibitor.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (00071015623, 'Lipitor 20mg', SYSDATE+600, 'brand', 'MF001', 'oral', 245.00, 800, 'Statin.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (00093317431, 'Albuterol Sulfate HFA', SYSDATE+365, 'generic', 'MF003', 'inhalation', 45.00, 500, 'Bronchodilator.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (00024592410, 'Lantus 100 Units/mL', SYSDATE+180, 'brand', 'MF005', 'parenteral', 320.00, 200, 'Long-acting insulin.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (50580060001, 'Ibuprofen 600mg', SYSDATE+730, 'generic', 'MF004', 'oral', 8.50, 5000, 'NSAID.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (45802045535, 'Hydrocortisone 2.5%', SYSDATE+600, 'generic', 'MF002', 'topical', 22.00, 600, 'Topical steroid.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (16714044101, 'Metformin HCl 500mg', SYSDATE+550, 'generic', 'MF003', 'oral', 10.00, 3000, 'Diabetes medication.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (99999000101, 'Custom Pain Relief Mix', SYSDATE+90, 'compounded', 'MF004', 'topical', 85.00, 50, 'Compounded cream.');
INSERT INTO Medication (ndcCode, name, expiration_date, type, manufacturerID, format, price, quantity_available, description) VALUES (12345678901, 'VitaMax Daily', SYSDATE+900, 'brand', 'MF005', 'other', 25.00, 1000, 'Multivitamin.');
INSERT INTO Medication VALUES (00074379702, 'Levothyroxine 50mcg', SYSDATE+400, 'generic', 'MF001', 'oral', 18.00, 2500, 'Thyroid hormone replacement.');
INSERT INTO Medication VALUES (00069406001, 'Azithromycin 250mg', SYSDATE+300, 'generic', 'MF002', 'oral', 22.50, 800, 'Antibiotic for respiratory infections.');
INSERT INTO Medication VALUES (00093293201, 'Amlodipine 5mg', SYSDATE+600, 'generic', 'MF003', 'oral', 9.00, 3000, 'Calcium channel blocker for hypertension.');
INSERT INTO Medication VALUES (50111043401, 'Hydrochlorothiazide 12.5mg', SYSDATE+500, 'generic', 'MF004', 'oral', 6.50, 1200, 'Diuretic for blood pressure.');
INSERT INTO Medication VALUES (00186504031, 'Omeprazole 20mg', SYSDATE+700, 'generic', 'MF005', 'oral', 14.00, 2200, 'Proton pump inhibitor for GERD.');
INSERT INTO Medication VALUES (00071101568, 'Gabapentin 300mg', SYSDATE+365, 'generic', 'MF001', 'oral', 16.50, 1800, 'Nerve pain medication.');
INSERT INTO Medication VALUES (00049005001, 'Sertraline 50mg', SYSDATE+450, 'generic', 'MF002', 'oral', 13.00, 1500, 'SSRI antidepressant.');
INSERT INTO Medication VALUES (00006001020, 'Montelukast 10mg', SYSDATE+550, 'generic', 'MF003', 'oral', 28.00, 900, 'Asthma and allergy prevention.');
INSERT INTO Medication VALUES (00173071920, 'Fluticasone Propionate', SYSDATE+200, 'generic', 'MF004', 'inhalation', 55.00, 400, 'Nasal steroid.');
INSERT INTO Medication VALUES (00054001725, 'Prednisone 10mg', SYSDATE+800, 'generic', 'MF005', 'oral', 8.00, 3000, 'Corticosteroid.');
INSERT INTO Medication VALUES (00456200511, 'Escitalopram 10mg', SYSDATE+400, 'generic', 'MF001', 'oral', 15.00, 1600, 'Antidepressant (Lexapro).');
INSERT INTO Medication VALUES (00039006012, 'Furosemide 40mg', SYSDATE+600, 'generic', 'MF002', 'oral', 7.50, 2000, 'Diuretic (Lasix).');
INSERT INTO Medication VALUES (00008084125, 'Pantoprazole 40mg', SYSDATE+500, 'generic', 'MF003', 'oral', 12.00, 1400, 'Stomach acid reducer.');
INSERT INTO Medication VALUES (50111056101, 'Trazodone 50mg', SYSDATE+300, 'generic', 'MF004', 'oral', 11.00, 800, 'Sedative antidepressant.');
INSERT INTO Medication VALUES (00555097202, 'Adderall XR 20mg', SYSDATE+250, 'brand', 'MF005', 'oral', 150.00, 300, 'ADHD medication.');
INSERT INTO Medication VALUES (00093005801, 'Tramadol 50mg', SYSDATE+365, 'generic', 'MF001', 'oral', 9.50, 1100, 'Pain relief.');
INSERT INTO Medication VALUES (00002323560, 'Duloxetine 30mg', SYSDATE+400, 'generic', 'MF002', 'oral', 26.00, 700, 'Nerve pain/Antidepressant.');
INSERT INTO Medication VALUES (00056017070, 'Warfarin 5mg', SYSDATE+300, 'generic', 'MF003', 'oral', 18.00, 500, 'Blood thinner.');
INSERT INTO Medication VALUES (00075032000, 'Clopidogrel 75mg', SYSDATE+500, 'generic', 'MF004', 'oral', 21.00, 1300, 'Antiplatelet agent.');
INSERT INTO Medication VALUES (00310027110, 'Quetiapine 25mg', SYSDATE+600, 'generic', 'MF005', 'oral', 19.50, 900, 'Antipsychotic.');
INSERT INTO Medication VALUES (63481062370, 'Lidocaine Patch 5%', SYSDATE+180, 'generic', 'MF001', 'topical', 45.00, 250, 'Pain patch.');
INSERT INTO Medication VALUES (24208081310, 'Timolol 0.5%', SYSDATE+365, 'generic', 'MF002', 'other', 14.00, 400, 'Eye drops for glaucoma.');
INSERT INTO Medication VALUES (00173044200, 'Ondansetron 4mg', SYSDATE+450, 'generic', 'MF003', 'oral', 8.50, 1000, 'Anti-nausea.');
INSERT INTO Medication VALUES (00517003125, 'Cyanocobalamin B12', SYSDATE+200, 'generic', 'MF004', 'parenteral', 12.00, 300, 'Vitamin B12 injection.');
INSERT INTO Medication VALUES (49502050002, 'EpiPen Auto-Injector', SYSDATE+365, 'brand', 'MF005', 'parenteral', 300.00, 150, 'Epinephrine for allergy.');


-- 4. POPULATE INVENTORY
INSERT INTO Inventory VALUES ('INV001', 60505013401, 200, 500, 300, 'stockroom');
INSERT INTO Inventory VALUES ('INV002', 60505013401, 1000, 1500, 1200, 'warehouse');
INSERT INTO Inventory VALUES ('INV003', 00071015623, 100, 80, 150, 'stockroom');
INSERT INTO Inventory VALUES ('INV004', 00093317431, 50, 200, 100, 'stockroom');
INSERT INTO Inventory VALUES ('INV005', 00024592410, 50, 150, 100, 'warehouse');
INSERT INTO Inventory VALUES ('INV006', 00074379702, 300, 1000, 500, 'warehouse'); -- Levo
INSERT INTO Inventory VALUES ('INV007', 00069406001, 100, 250, 150, 'stockroom'); -- Azithro
INSERT INTO Inventory VALUES ('INV008', 00093293201, 500, 1500, 600, 'warehouse'); -- Amlo
INSERT INTO Inventory VALUES ('INV009', 00555097202, 50, 100, 80, 'stockroom'); -- Adderall (Locked)
INSERT INTO Inventory VALUES ('INV010', 49502050002, 20, 50, 30, 'stockroom'); -- EpiPen
INSERT INTO Inventory VALUES ('INV011', 00071101568, 200, 800, 400, 'warehouse'); -- Gabapentin
INSERT INTO Inventory VALUES ('INV012', 00186504031, 400, 1200, 600, 'warehouse'); -- Omeprazole
INSERT INTO Inventory VALUES ('INV013', 00006001020, 100, 400, 200, 'stockroom'); -- Montelukast
INSERT INTO Inventory VALUES ('INV014', 63481062370, 50, 150, 75, 'stockroom'); -- Lidocaine
INSERT INTO Inventory VALUES ('INV015', 24208081310, 50, 200, 100, 'stockroom'); -- Timolol


-- 5. POPULATE CUSTOMER (14 Total - 10 New)
INSERT INTO CUSTOMER VALUES ('CUST001', 'John Doe', '8185551001', 'john.doe@email.com', '12 Maple St, Springfield, IL', TO_DATE('1980-05-15', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST002', 'Jane Smith', '8185551002', 'jane.smith@email.com', '34 Oak Ave, Springfield, IL', TO_DATE('1992-08-22', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST003', 'Robert Johnson', '8185551003', 'bob.j@email.com', '56 Pine Ln, Springfield, IL', TO_DATE('1975-01-10', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST004', 'Emily Davis', '8185551004', 'emily.d@email.com', '78 Cedar Blvd, Springfield, IL', TO_DATE('2001-11-30', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST005', 'Michael Brown', '8185551005', 'mbrown@email.com', '890 Elm St, Boston, MA', TO_DATE('1985-03-12', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST006', 'Sarah Wilson', '8185551006', 'swilson@email.com', '432 Birch Rd, Austin, TX', TO_DATE('1990-07-04', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST007', 'David Clark', '8185551007', 'dclark@email.com', '159 Spruce Ave, Miami, FL', TO_DATE('1978-09-21', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST008', 'Jennifer Lewis', '8185551008', 'jlewis@email.com', '753 Ash Dr, Seattle, WA', TO_DATE('1988-12-11', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST009', 'James Walker', '8185551009', 'jwalker@email.com', '951 Palm Way, San Diego, CA', TO_DATE('1965-06-30', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST010', 'Maria Hall', '8185551010', 'mhall@email.com', '357 Fir St, Denver, CO', TO_DATE('1995-02-14', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST011', 'Robert Allen', '8185551011', 'rallen@email.com', '258 Redwood Ln, Portland, OR', TO_DATE('1982-11-05', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST012', 'Patricia Young', '8185551012', 'pyoung@email.com', '147 Sequoia Blvd, Phoenix, AZ', TO_DATE('1970-04-20', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST013', 'Charles King', '8185551013', 'cking@email.com', '369 Dogwood Ct, Atlanta, GA', TO_DATE('1998-08-15', 'YYYY-MM-DD'));
INSERT INTO CUSTOMER VALUES ('CUST014', 'Linda Wright', '8185551014', 'lwright@email.com', '963 Magnolia Pl, Nashville, TN', TO_DATE('1984-01-25', 'YYYY-MM-DD'));


-- 6. POPULATE PURCHASE_ORDER (18 Total - 15 New)
INSERT INTO Purchase_Order VALUES ('PO1001', 'SUP001', SYSDATE-10, SYSDATE-5, 'delivered', 1550.00);
INSERT INTO Purchase_Order VALUES ('PO1002', 'SUP002', SYSDATE-3, SYSDATE+2, 'shipped', 3200.00);
INSERT INTO Purchase_Order VALUES ('PO1003', 'SUP003', SYSDATE, SYSDATE+5, 'placed', 450.00);
INSERT INTO Purchase_Order VALUES ('PO1004', 'SUP004', SYSDATE-15, SYSDATE-10, 'delivered', 2500.00);
INSERT INTO Purchase_Order VALUES ('PO1005', 'SUP005', SYSDATE-12, SYSDATE-8, 'delivered', 1200.00);
INSERT INTO Purchase_Order VALUES ('PO1006', 'SUP006', SYSDATE-5, SYSDATE, 'delivered', 800.00);
INSERT INTO Purchase_Order VALUES ('PO1007', 'SUP007', SYSDATE-2, SYSDATE+1, 'shipped', 3000.00);
INSERT INTO Purchase_Order VALUES ('PO1008', 'SUP008', SYSDATE-1, SYSDATE+3, 'processing', 5000.00);
INSERT INTO Purchase_Order VALUES ('PO1009', 'SUP009', SYSDATE, SYSDATE+4, 'placed', 1500.00);
INSERT INTO Purchase_Order VALUES ('PO1010', 'SUP010', SYSDATE, SYSDATE+5, 'placed', 2200.00);
INSERT INTO Purchase_Order VALUES ('PO1011', 'SUP001', SYSDATE-8, SYSDATE-4, 'delivered', 900.00);
INSERT INTO Purchase_Order VALUES ('PO1012', 'SUP002', SYSDATE-4, SYSDATE, 'delivered', 4500.00);
INSERT INTO Purchase_Order VALUES ('PO1013', 'SUP003', SYSDATE-1, SYSDATE+2, 'shipped', 1100.00);
INSERT INTO Purchase_Order VALUES ('PO1014', 'SUP004', SYSDATE, SYSDATE+3, 'processing', 2800.00);
INSERT INTO Purchase_Order VALUES ('PO1015', 'SUP005', SYSDATE, SYSDATE+5, 'placed', 600.00);
INSERT INTO Purchase_Order VALUES ('PO1016', 'SUP006', SYSDATE-20, SYSDATE-15, 'delivered', 7500.00);
INSERT INTO Purchase_Order VALUES ('PO1017', 'SUP007', SYSDATE-2, SYSDATE+1, 'processing', 1800.00);
INSERT INTO Purchase_Order VALUES ('PO1018', 'SUP008', SYSDATE, SYSDATE+4, 'placed', 3200.00);


-- 7. POPULATE PURCHASE_ORDER_DETAIL
INSERT INTO Purchase_Order_Detail VALUES ('PO1001', 60505013401, 100, 5.50, 550.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1001', 68180051301, 250, 4.00, 1000.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1002', 00024592410, 10, 320.00, 3200.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1003', 00093317431, 10, 45.00, 450.00);

-- PO1004: Levothyroxine, Amlodipine
INSERT INTO Purchase_Order_Detail VALUES ('PO1004', 00074379702, 100, 10.00, 1000.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1004', 00093293201, 300, 5.00, 1500.00);

-- PO1005: Azithromycin
INSERT INTO Purchase_Order_Detail VALUES ('PO1005', 00069406001, 80, 15.00, 1200.00);

-- PO1006: Hydrochlorothiazide, Omeprazole
INSERT INTO Purchase_Order_Detail VALUES ('PO1006', 50111043401, 100, 3.00, 300.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1006', 00186504031, 50, 10.00, 500.00);

-- PO1007: Adderall XR, Gabapentin
INSERT INTO Purchase_Order_Detail VALUES ('PO1007', 00555097202, 20, 120.00, 2400.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1007', 00071101568, 50, 12.00, 600.00);

-- PO1008: EpiPen, Sertraline
INSERT INTO Purchase_Order_Detail VALUES ('PO1008', 49502050002, 20, 200.00, 4000.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1008', 00049005001, 100, 10.00, 1000.00);

-- PO1009: Montelukast, Fluticasone
INSERT INTO Purchase_Order_Detail VALUES ('PO1009', 00006001020, 50, 20.00, 1000.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1009', 00173071920, 10, 50.00, 500.00);

-- PO1010: Prednisone, Escitalopram
INSERT INTO Purchase_Order_Detail VALUES ('PO1010', 00054001725, 200, 5.00, 1000.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1010', 00456200511, 100, 12.00, 1200.00);

-- PO1011: Furosemide, Pantoprazole
INSERT INTO Purchase_Order_Detail VALUES ('PO1011', 00039006012, 100, 5.00, 500.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1011', 00008084125, 50, 8.00, 400.00);

-- PO1012: Trazodone, Tramadol, Duloxetine (Psych/Pain mix)
INSERT INTO Purchase_Order_Detail VALUES ('PO1012', 50111056101, 100, 8.00, 800.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1012', 00093005801, 200, 6.00, 1200.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1012', 00002323560, 125, 20.00, 2500.00);

-- PO1013: Warfarin
INSERT INTO Purchase_Order_Detail VALUES ('PO1013', 00056017070, 100, 11.00, 1100.00);

-- PO1014: Clopidogrel, Quetiapine
INSERT INTO Purchase_Order_Detail VALUES ('PO1014', 00075032000, 100, 15.00, 1500.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1014', 00310027110, 100, 13.00, 1300.00);

-- PO1015: Lidocaine
INSERT INTO Purchase_Order_Detail VALUES ('PO1015', 63481062370, 20, 30.00, 600.00);

-- PO1016: Timolol, Ondansetron
INSERT INTO Purchase_Order_Detail VALUES ('PO1016', 24208081310, 500, 10.00, 5000.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1016', 00173044200, 500, 5.00, 2500.00);

-- PO1017: B12
INSERT INTO Purchase_Order_Detail VALUES ('PO1017', 00517003125, 200, 9.00, 1800.00);

-- PO1018: Metformin, Lisinopril
INSERT INTO Purchase_Order_Detail VALUES ('PO1018', 16714044101, 200, 8.00, 1600.00);
INSERT INTO Purchase_Order_Detail VALUES ('PO1018', 68180051301, 400, 4.00, 1600.00);


-- 8. POPULATE CUSTOMER_ORDER (28 Total - 25 New)
INSERT INTO CUSTOMER_ORDER VALUES ('CO5001', 'CUST001', SYSTIMESTAMP-1, SYSTIMESTAMP, 'ready', SYSDATE, 55.50);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5002', 'CUST002', SYSTIMESTAMP, SYSTIMESTAMP+1, 'processing', NULL, 245.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5003', 'CUST001', SYSTIMESTAMP, SYSTIMESTAMP+2, 'received', NULL, 20.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5004', 'CUST003', SYSTIMESTAMP-5, SYSTIMESTAMP-4, 'ready', SYSDATE-3, 18.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5005', 'CUST004', SYSTIMESTAMP-4, SYSTIMESTAMP-2, 'ready', SYSDATE-1, 45.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5006', 'CUST005', SYSTIMESTAMP-3, SYSTIMESTAMP, 'ready', SYSDATE, 9.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5007', 'CUST006', SYSTIMESTAMP-2, SYSTIMESTAMP, 'ready', NULL, 36.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5008', 'CUST007', SYSTIMESTAMP, SYSTIMESTAMP+1, 'processing', NULL, 150.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5009', 'CUST008', SYSTIMESTAMP, SYSTIMESTAMP+1, 'processing', NULL, 26.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5010', 'CUST009', SYSTIMESTAMP, SYSTIMESTAMP+2, 'received', NULL, 15.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5011', 'CUST010', SYSTIMESTAMP, SYSTIMESTAMP+2, 'received', NULL, 42.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5012', 'CUST011', SYSTIMESTAMP-10, SYSTIMESTAMP-8, 'ready', SYSDATE-5, 28.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5013', 'CUST012', SYSTIMESTAMP-8, SYSTIMESTAMP-6, 'ready', SYSDATE-2, 55.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5014', 'CUST013', SYSTIMESTAMP-2, SYSTIMESTAMP, 'processing', NULL, 8.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5015', 'CUST014', SYSTIMESTAMP-1, SYSTIMESTAMP+1, 'processing', NULL, 60.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5016', 'CUST001', SYSTIMESTAMP, SYSTIMESTAMP+1, 'received', NULL, 12.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5017', 'CUST002', SYSTIMESTAMP, SYSTIMESTAMP+1, 'received', NULL, 11.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5018', 'CUST003', SYSTIMESTAMP-1, SYSTIMESTAMP, 'ready', SYSDATE, 150.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5019', 'CUST004', SYSTIMESTAMP-2, SYSTIMESTAMP, 'processing', NULL, 9.50);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5020', 'CUST005', SYSTIMESTAMP, SYSTIMESTAMP+2, 'received', NULL, 52.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5021', 'CUST006', SYSTIMESTAMP-5, SYSTIMESTAMP-3, 'ready', SYSDATE-1, 36.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5022', 'CUST007', SYSTIMESTAMP, SYSTIMESTAMP+1, 'processing', NULL, 21.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5023', 'CUST008', SYSTIMESTAMP, SYSTIMESTAMP+2, 'received', NULL, 19.50);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5024', 'CUST009', SYSTIMESTAMP-1, SYSTIMESTAMP, 'ready', SYSDATE, 90.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5025', 'CUST010', SYSTIMESTAMP, SYSTIMESTAMP+1, 'processing', NULL, 14.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5026', 'CUST011', SYSTIMESTAMP, SYSTIMESTAMP+2, 'received', NULL, 8.50);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5027', 'CUST012', SYSTIMESTAMP-2, SYSTIMESTAMP, 'ready', NULL, 12.00);
INSERT INTO CUSTOMER_ORDER VALUES ('CO5028', 'CUST013', SYSTIMESTAMP, SYSTIMESTAMP+1, 'processing', NULL, 300.00);


-- 9. POPULATE CUSTOMER_ORDER_DETAIL
INSERT INTO Customer_Order_Detail VALUES ('CO5001', 60505013401, 2, 31.00);
INSERT INTO Customer_Order_Detail VALUES ('CO5001', 12345678901, 1, 24.50);
INSERT INTO Customer_Order_Detail VALUES ('CO5002', 00071015623, 1, 245.00);
INSERT INTO Customer_Order_Detail VALUES ('CO5003', 16714044101, 2, 20.00);
INSERT INTO Customer_Order_Detail VALUES ('CO5004', 00074379702, 1, 18.00); -- Levo
INSERT INTO Customer_Order_Detail VALUES ('CO5005', 00069406001, 2, 45.00); -- Azithro x2
INSERT INTO Customer_Order_Detail VALUES ('CO5006', 00093293201, 1, 9.00); -- Amlo
INSERT INTO Customer_Order_Detail VALUES ('CO5007', 00074379702, 2, 36.00); -- Levo x2
INSERT INTO Customer_Order_Detail VALUES ('CO5008', 00555097202, 1, 150.00); -- Adderall
INSERT INTO Customer_Order_Detail VALUES ('CO5009', 00049005001, 2, 26.00); -- Sertraline x2
INSERT INTO Customer_Order_Detail VALUES ('CO5010', 00456200511, 1, 15.00); -- Escitalopram
INSERT INTO Customer_Order_Detail VALUES ('CO5011', 00075032000, 2, 42.00); -- Clopidogrel x2
INSERT INTO Customer_Order_Detail VALUES ('CO5012', 00006001020, 1, 28.00); -- Montelukast
INSERT INTO Customer_Order_Detail VALUES ('CO5013', 00173071920, 1, 55.00); -- Fluticasone
INSERT INTO Customer_Order_Detail VALUES ('CO5014', 00054001725, 1, 8.00); -- Prednisone
INSERT INTO Customer_Order_Detail VALUES ('CO5015', 63481062370, 1, 45.00); -- Lidocaine
INSERT INTO Customer_Order_Detail VALUES ('CO5015', 60505013401, 1, 15.00); -- Amoxicillin
INSERT INTO Customer_Order_Detail VALUES ('CO5016', 00008084125, 1, 12.00); -- Pantoprazole
INSERT INTO Customer_Order_Detail VALUES ('CO5017', 50111056101, 1, 11.00); -- Trazodone
INSERT INTO Customer_Order_Detail VALUES ('CO5018', 00555097202, 1, 150.00); -- Adderall
INSERT INTO Customer_Order_Detail VALUES ('CO5019', 00093005801, 1, 9.50); -- Tramadol
INSERT INTO Customer_Order_Detail VALUES ('CO5020', 00002323560, 2, 52.00); -- Duloxetine x2
INSERT INTO Customer_Order_Detail VALUES ('CO5021', 00056017070, 2, 36.00); -- Warfarin x2
INSERT INTO Customer_Order_Detail VALUES ('CO5022', 00075032000, 1, 21.00); -- Clopidogrel
INSERT INTO Customer_Order_Detail VALUES ('CO5023', 00310027110, 1, 19.50); -- Quetiapine
INSERT INTO Customer_Order_Detail VALUES ('CO5024', 63481062370, 2, 90.00); -- Lidocaine x2
INSERT INTO Customer_Order_Detail VALUES ('CO5025', 24208081310, 1, 14.00); -- Timolol
INSERT INTO Customer_Order_Detail VALUES ('CO5026', 00173044200, 1, 8.50); -- Ondansetron
INSERT INTO Customer_Order_Detail VALUES ('CO5027', 00517003125, 1, 12.00); -- B12
INSERT INTO Customer_Order_Detail VALUES ('CO5028', 49502050002, 1, 300.00); -- EpiPen

-- 10. POPULATE WAREHOUSE_ORDER
-- Linking Medications to Suppliers for restock.
-- Orders from last month (Likely delivered)
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO101', 60505013401, 'SUP001', 500, SYSDATE-30); -- Amoxicillin
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO102', 00071015623, 'SUP002', 200, SYSDATE-25); -- Lipitor
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO103', 00024592410, 'SUP005', 50, SYSDATE-20);  -- Lantus
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO104', 00093317431, 'SUP003', 100, SYSDATE-15); -- Albuterol
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO105', 00074379702, 'SUP001', 300, SYSDATE-12); -- Levothyroxine

-- Orders from this week (Recently delivered or arriving)
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO106', 00069406001, 'SUP002', 150, SYSDATE-5);  -- Azithromycin
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO107', 00093293201, 'SUP003', 500, SYSDATE-2);  -- Amlodipine
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO108', 50111043401, 'SUP004', 200, SYSDATE-1);  -- Hydrochlorothiazide
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO109', 00186504031, 'SUP005', 400, SYSDATE);    -- Omeprazole

-- Future Orders (Pending)
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO110', 00071101568, 'SUP006', 250, SYSDATE+2);  -- Gabapentin
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO111', 00049005001, 'SUP007', 100, SYSDATE+5);  -- Sertraline
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO112', 00006001020, 'SUP008', 300, SYSDATE+7);  -- Montelukast
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO113', 49502050002, 'SUP009', 20, SYSDATE+10);  -- EpiPen
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO114', 00555097202, 'SUP010', 50, SYSDATE+14);  -- Adderall XR
INSERT INTO Warehouse_Order (warehouse_order_ID, medicationID, supplierID, stock_on_order, delivery_date)
VALUES ('WHO115', 63481062370, 'SUP001', 100, SYSDATE+20); -- Lidocaine Patch


-- 11. POPULATE DISPOSAL
-- Tracking waste, expired meds, and damaged goods.

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP001', 60505013401, SYSDATE-10, 50, SYSDATE-5, 'Expired'); -- Amoxicillin

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP002', 00024592410, SYSDATE+180, 5, SYSDATE-2, 'Damaged during transit'); -- Lantus (Insulin)

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP003', 99999000101, SYSDATE+60, 10, SYSDATE-15, 'Recall - Batch 2023X'); -- Custom Mix

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP004', 50580060001, SYSDATE+400, 100, SYSDATE-20, 'Contamination - Broken Seal'); -- Ibuprofen

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP005', 00093317431, SYSDATE-5, 20, SYSDATE-1, 'Expired'); -- Albuterol

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP006', 00054001725, SYSDATE+300, 50, SYSDATE-3, 'Water Damage in Storage'); -- Prednisone

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP007', 49502050002, SYSDATE-2, 2, SYSDATE, 'Expired'); -- EpiPen

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP008', 24208081310, SYSDATE+200, 10, SYSDATE-8, 'Dropped/Shattered'); -- Timolol Eye Drops

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP009', 00517003125, SYSDATE+100, 5, SYSDATE-12, 'Temperature Excursion'); -- B12 Vials

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP010', 00002323560, SYSDATE+400, 30, SYSDATE-25, 'Recall - Label Error'); -- Duloxetine

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP011', 00093005801, SYSDATE+365, 15, SYSDATE-10, 'Damaged Packaging'); -- Tramadol

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP012', 00075032000, SYSDATE-20, 100, SYSDATE-18, 'Expired'); -- Clopidogrel

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP013', 00071015623, SYSDATE+500, 200, SYSDATE-30, 'Flood Damage'); -- Lipitor

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP014', 16714044101, SYSDATE+550, 60, SYSDATE-4, 'Contamination - Pest'); -- Metformin

INSERT INTO Disposal (disposal_ID, medicationID, expiration_date, quantity, disposal_date, reason)
VALUES ('DISP015', 00555097202, SYSDATE+250, 5, SYSDATE-2, 'Count Discrepancy/Loss'); -- Adderall (Controls)


-- 12. POPULATE WAREHOUSE_LOG
-- Recording the receipt and checking of Warehouse_Orders.
-- Links to warehouse_order_ID.

-- Log for WHO101 (Amoxicillin) - Perfect receipt
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG001', 'WHO101', 60505013401, 500, 'Received', SYSDATE-30, 'Full shipment received intact.', 'J.Smith', SYSTIMESTAMP-30);

-- Log for WHO102 (Lipitor) - Shortage
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG002', 'WHO102', 00071015623, 190, 'Issue-Short', SYSDATE-25, 'Short shipment - 10 units missing.', 'S.Doe', SYSTIMESTAMP-25);

-- Log for WHO103 (Lantus) - Cold Chain Check
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG003', 'WHO103', 00024592410, 50, 'Received', SYSDATE-20, 'Cold chain temperature verified ok.', 'M.Manager', SYSTIMESTAMP-20);

-- Log for WHO104 (Albuterol)
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG004', 'WHO104', 00093317431, 100, 'Received', SYSDATE-15, 'Received on dock 2.', 'R.Johnson', SYSTIMESTAMP-15);

-- Log for WHO105 (Levothyroxine) - Damaged box
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG005', 'WHO105', 00074379702, 290, 'Issue-Damaged', SYSDATE-12, 'One box crushed, 10 units discarded.', 'J.Smith', SYSTIMESTAMP-12);

-- Log for WHO106 (Azithromycin)
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG006', 'WHO106', 00069406001, 150, 'Received', SYSDATE-5, 'Checked in by night crew.', 'T.Night', SYSTIMESTAMP-5);

-- Log for WHO107 (Amlodipine)
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG007', 'WHO107', 00093293201, 500, 'Received', SYSDATE-2, 'Standard receipt.', 'J.Smith', SYSTIMESTAMP-2);

-- Log for WHO108 (Hydrochlorothiazide)
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG008', 'WHO108', 50111043401, 200, 'Received', SYSDATE-1, 'All seals intact.', 'B.Logistics', SYSTIMESTAMP-1);

-- Log for WHO109 (Omeprazole) - Just arrived today
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG009', 'WHO109', 00186504031, 400, 'Processing', NULL, 'Pallet on dock, counting in progress.', 'J.Smith', SYSTIMESTAMP);

-- Log for WHO110 (Gabapentin) - Pre-log / Advance Shipping Notice
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG010', 'WHO110', 00071101568, 0, 'ASN Received', NULL, 'Tracking #1Z999...', 'System', SYSTIMESTAMP);

-- Historical correction example
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG011', 'WHO101', 60505013401, 0, 'Audit', SYSDATE-28, 'Inventory count verified correct.', 'Auditor', SYSTIMESTAMP-28);

-- Log for partial receipt
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG012', 'WHO102', 00071015623, 10, 'Resolution', SYSDATE-20, 'Supplier sent missing 10 units separately.', 'S.Doe', SYSTIMESTAMP-20);

-- Log for damaged return processing
INSERT INTO Warehouse_Log (logID, warehouse_order_ID, medicationID, quantity_received, status, date_closed, notes, author, log_date)
VALUES ('LOG013', 'WHO105', 00074379702, 0, 'Return', SYSDATE-10, 'Damaged goods return authorization #RA555.', 'J.Smith', SYSTIMESTAMP-10);
