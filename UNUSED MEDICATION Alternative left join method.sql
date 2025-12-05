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