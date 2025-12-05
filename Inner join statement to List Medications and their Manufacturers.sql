-- Inner Join to list Medications and their Manufacturers --
SELECT 
    Medication.ndcCode,
    Medication.name AS Medication_Name,
    Medication.type,
    Manufacturer.name AS Manufacturer_Name,
    Manufacturer.phone,
    Manufacturer.email,
    Manufacturer.address
FROM 
    Medication
INNER JOIN 
    Manufacturer ON Medication.manufacturerID = Manufacturer.manufacturerID;