-- Referential Integrity Tests

-- 1. INSERTION
-- This test should prompt an error, given that the tables are restricted so that orphan data cannot be accidentally created.
INSERT INTO Medication (ndcCode, name, manufacturerID, quantity_available)
VALUES (99999999999, 'Ghost Pill', 'BAD_ID', 100);

-- 2. DELETION
-- This test should prompt an error, preventing data loss from deleting a manufacturer but not their medications as well.
DELETE FROM Supplier WHERE supplierID = 'SUP001';

-- 3. UPDATING
-- This test should prompt an error, avoiding writing over existing customer data by attempting to modify a unique CUSTOMERID.
UPDATE Customer SET customer_id = 'NEW_ID' WHERE customer_id = 'CUST001';