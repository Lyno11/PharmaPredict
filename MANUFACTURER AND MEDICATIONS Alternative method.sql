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