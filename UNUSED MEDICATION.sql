-- Left Join To List all the medications that have never been ordered--
SELECT 
    Medication.name, 
    Medication.ndcCode
FROM 
    Medication
LEFT JOIN 
    Customer_Order_Detail ON Medication.ndcCode = Customer_Order_Detail.medication_ID
WHERE 
    Customer_Order_Detail.order_number IS NULL;