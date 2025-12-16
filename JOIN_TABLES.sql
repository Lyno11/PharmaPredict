-- DANTE: SUPPLIER PERFORMANCE
-- Calculate total amount spent with each supplier.
SELECT
    s.NAME AS "Supplier",
    COUNT(po.ORDERID) AS "Total Orders",
    SUM(po.TOTAL_COST) AS "Total Cost of All Orders"
FROM SUPPLIER s
JOIN PURCHASE_ORDER po ON s.SUPPLIERID = po.SUPPLIERID
GROUP BY
    s.NAME,
    s.SUPPLIERID;

-- DANTE: CUSTOMER ORDER HISTORY
-- View what customers ordered, including customer details and medication names.
-- Joins Customer -> Customer_Order -> Customer_Order_Detail -> Medication --
SELECT
    c.NAME AS "Customer Name",
    co.ORDER_NUMBER,
    co.DATE_PLACED,
    med.NAME AS "Medication Name",
    codet.QUANTITY_ORDERED,
    codet.SUBTOTAL
FROM CUSTOMER c
JOIN CUSTOMER_ORDER co ON c.CUSTOMER_ID = co.CUSTOMER_ID
JOIN CUSTOMER_ORDER_DETAIL codet ON co.ORDER_NUMBER = codet.ORDER_NUMBER
JOIN MEDICATION med ON codet.MEDICATION_ID = med.NDCCODE
ORDER BY co.DATE_PLACED DESC;

-- DANTE: INVENTORY STATUS
-- View current stock levels with the actual medication names instead of just IDs.
SELECT
    i.INVENTORYID,
    med.NAME AS "Medication Name",
    i.CURRENT_STOCK,
    i.LOCATION,
    CASE
        WHEN i.CURRENT_STOCK <= i.MIN_QUANTITY THEN 'REORDER'
        ELSE 'OK'
    END AS "Stock Status"
FROM INVENTORY i
JOIN MEDICATION med ON i.MEDICATIONID = med.NDCCODE;

-- Lyno
--UNUSED MEDICATIONS
--This qurey is to view the "Dead Stock", ("Select medication where a corresponding order does not exist").
--Implement Left Join Operation 
SELECT 
    name, 
    ndcCode
FROM 
    Medication m
WHERE NOT EXISTS (
    SELECT 1 
    FROM Customer_Order_Detail c 
    WHERE c.medication_ID = m.ndcCode
);

--Lyno
--MANUFACTURER AND MEDICATION
-- Inner Join to list Medications and their Manufacturers --
WITH Drug_List AS (
    SELECT ndcCode, name, type, manufacturerID 
    FROM Medication
),
Maker_Info AS (
    SELECT manufacturerID, name, phone, email, address 
    FROM Manufacturer
)
SELECT 
    d.ndcCode,
    d.name AS Medication_Name,
    d.type,
    m.name AS Manufacturer_Name,
    m.phone,
    m.email
FROM 
    Drug_List d
INNER JOIN 
    Maker_Info m ON d.manufacturerID = m.manufacturerID;

-- PATRICK: PURCHASE ORDERS WITH SUPPLIER INFO
-- See which supplier fulfilled which purchase order.
SELECT 
    po.ORDERID,
    po.ORDER_DATE,
    po.TOTAL_COST,
    s.SUPPLIERID,
    s.NAME AS "Supplier Name",
    s.PHONE AS "Supplier Phone"
FROM PURCHASE_ORDER po
JOIN SUPPLIER s ON po.SUPPLIERID = s.SUPPLIERID
ORDER BY po.ORDER_DATE DESC;

-- PATRICK: DETAILED PURCHASE ORDER RECEIPT
-- View the specific items (medications) inside a Purchase Order.
SELECT 
    po.ORDERID,
    pod.MEDICATIONID,
    med.NAME AS "Medication Name",
    med.TYPE,
    med.FORMAT,
    pod.QUANTITY,
    pod.UNIT_COST,
    (pod.QUANTITY * pod.UNIT_COST) AS TOTAL_COST
FROM PURCHASE_ORDER po
JOIN PURCHASE_ORDER_DETAIL pod ON po.ORDERID = pod.ORDERID
JOIN MEDICATION med ON pod.MEDICATIONID = med.NDCCODE
ORDER BY po.ORDERID;
