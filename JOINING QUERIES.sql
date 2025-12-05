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